Make your plugin even more useful by exposing remote tutorials directly from the **ManiVault Studio** start page.

<img src="https://github.com/user-attachments/assets/4f9b0de9-c927-41e6-b560-93268356addd" alt="Project Teaser" width="500">  

*A preview of what the user will experience when remote tutorials are configured correctly.*

---

## Purpose  
This guide explains how plugin developers can make their **ManiVault Studio** tutorials available remotely. These tutorials will show up on the **ManiVault Studio** start page, making them easily discoverable and instantly accessible by users.

---

## Step-by-Step Instructions

### 1. Host Projects Online (optional) 
If you plan to accompany tutorials with example projects, you must place one or more projects on a web server or any web-accessible location. **ManiVault Studio** will download these projects if tutorials come with projects.

### 2. Create a Tutorials JSON File  
The plugin developer must create a **JSON** file describing the tutorials they want to expose to **ManiVault Studio** users. This file must conform to the [tutorials JSON schema](https://github.com/ManiVaultStudio/core/blob/feature/validate_downloaded_json_content_test/ManiVault/res/json/tutorials.schema.json). Each tutorial entry in the JSON can include information about the tutorial and optionally a project download link.

Each entry describes one project and should include:
- `Title`, the tutorial title.
- `Url`, link to optional project file.
- `Summary`, tutorial description (HTML allowed).
- `FullPost`, the tutorial **HTML** content.
- `RequiredPlugins` list (if any plugin is not available on the user end, the tutorial project will not be able to load, see the [Caveats and notes](#Caveats--Notes) section for more info).
- `Tags`, additional tags.
- `Date`, the date the tutorial was published.
- `minimum-version-major`, the major part of the minimum `ManiVault Studio` version.
- `minimum-version-minor`, the minor part of the minimum `ManiVault Studio` version.

For example:
```json
[
  {
    "title":"Working with the data hierarchy plugin",
    "tags":["DataHierarchyPlugin","GettingStarted","SystemPlugin","ViewPlugin","Dataset","Hierarchy"],
    "date":"2024-11-20 12:00:00 +0000",
    "icon":"plug",
    "summary":"Learn how to work with the data hierarchy plugin.",
    "fullpost":"<p></details>\n",
    "url":"https://www.manivault.studio/tutorials/data-hierachy-plugin/",
    "project":"https://github.com/ManiVaultStudio/core/releases/download/tutorial-projects-1.0/data-hierarchy-plugin.mv",
    "minimum-version-major":1,
    "minimum-version-minor":2,
    "plugins":["Data hierarchy","Data properties","Image Viewer"]
  }
]
```
*You can find other **ManiVault Studio** **JSON schemas** [here](https://github.com/ManiVaultStudio/core/tree/feature/validate_downloaded_json_content_test/ManiVault/res/json).*

3. Upload the JSON File  
   Once ready, upload the tutorials JSON file to a web server so ManiVault Studio can locate and download it.

4. Register the JSON URL in Your Plugin
In your plugin factory (either in `mv::PluginFactory::PluginFactory()` or `mv::PluginFactory::initialize()`), register the **JSON**'s URL with:

```cpp
mv::PluginFactory::getTutorialsDsnsAction().addString("https://example.com/my_plugin_tutorials.json");
```