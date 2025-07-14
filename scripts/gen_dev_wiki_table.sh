#!/usr/bin/env bash
# Usage: export CORE_PREFIX="release/core_1.3/" ./gen_dev_wiki_table.sh > plugins-table.md
set -e

# Prefix that determines the core version and the plugin-branch namespace:
: "${CORE_PREFIX:?Need to set CORE_PREFIX, e.g. export CORE_PREFIX=release/core_1.3/}"

# Derive the core version (strip "release/core_" and trailing slash)
core_version="${CORE_PREFIX#release/core_}"      # yields "1.3/"
core_version="${core_version%/}"                  # yields "1.3"

# Your list of repos to build the table for:
repos=(
  "Scatterplot|View|master"
  "ImageViewerPlugin|View|master"
  "HeatMap|View|master"
  "ParallelCoordinatesPlugin|View|master"
  "SpectralViewPlugin|View|main"
  "t-SNE-Analysis|Analysis|master"
  "MeanShiftClustering|Analysis|master"
  "PcaPlugin|Analysis|main"
  "SpidrPlugin|Analysis|main"
  "BinIO|IO|master"
  "ExtCsvLoader|IO|main"
  "ImageLoaderPlugin|IO|master"
  "HDF5Loader|IO|master"
  "UMAP-Plugin|Analysis|main"
)

owner="ManiVaultStudio"

# Print markdown header (now with “Versions” column)
echo "| Plugin | Type | Compatible Core | Version | Active | Status |"
echo "|--------|:----:|:--------:|:----------------:|:------:|:------:|"


for entry in "${repos[@]}"; do
    IFS='|' read -r repo type branch <<<"$entry"

  # Badges
  active_badge="![last commit](https://img.shields.io/github/last-commit/$owner/$repo/$branch)"
  status_badge="![ci-build](https://github.com/$owner/$repo/actions/workflows/build.yml/badge.svg?branch=$branch)"

  # Try to fetch PluginInfo.json
  plugininfo_url="https://raw.githubusercontent.com/$owner/$repo/$branch/PluginInfo.json"
  json=$(curl -s -f "$plugininfo_url" || echo "")

  if [[ -n "$json" ]]; then
    plugin_name=$(echo "$json" | jq -r '.name // "'"$repo"'"')
    core_version=$(echo "$json" | jq -r '.version.core // [] | join(", ")')
    plugin_versions=$(echo "$json" | jq -r '.version.plugin // "N/A"')
  else
    plugin_name="$repo"
    core_version="$core_version"
    
    # Get matching plugin branches
    branches_json=$(curl -s -H "Accept: application/vnd.github+json" \
      "https://api.github.com/repos/$owner/$repo/branches?per_page=100")

    plugin_versions=$(jq -r '
        .[].name
        | select(startswith("'"$CORE_PREFIX"'"))
        | sub("^'"$CORE_PREFIX"'";"")
      ' <<<"$branches_json" \
      | paste -sd', ' -)

    [[ -z "$plugin_versions" ]] && plugin_versions="N/A"
  fi

  echo "| [$plugin_name](https://github.com/$owner/$repo) \
| $type \
| $core_version \
| $plugin_versions \
| $active_badge \
| $status_badge |"
done