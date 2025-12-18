The main collaborative development of ManiVault takes place on [github.com/ManiVaultStudio](https://github.com/ManiVaultStudio) using [git](https://git-scm.com/). Here is a collection of best practices for version control and collaboration within this project:
- Follow the [GitHub flow](https://docs.github.com/en/get-started/using-github/github-flow) development strategy:
  1. Create a branch
  2. Make changes
  3. Create a pull request
  4. Address review comments and ensure all workflows pass
  5. Merge your pull request
  6. Delete your branch
  - For additional context, have a look at other development strategies like more [trunk-based](https://trunkbaseddevelopment.com) approaches or [git-flow](https://www.youtube.com/watch?v=_w6TwnLCFwA)
- Keep your commit messages clean:
  - Keep commits small and focused
  - Write descriptive commit messages
- Prefer squash-commits over merge-commits:
  - When merging a feature branch into main, [squash your commits](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/about-pull-request-merges#squash-and-merge-your-commits) unless you have a specific reason not to
    - Examples for when not to squash: merging from a feature branch into another feature branch to keep a full commit history for easier reviewing on PRs to master
  - You can change the merge type [on the PR page](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/merging-a-pull-request#merging-a-pull-request)
- Release branches should be regarded as frozen:
  - Do not develop new features based on release branches
  - Do not branch of from release branches
  - Only cherry-pick changes (e.g. fixes) from main to release branches
- Avoid committing generated or binary files by keeping .gitignore file up-to-date
- Make your life easier with a [git GUI client](https://git-scm.com/tools/guis) and the [git cheat-sheet](https://git-scm.com/cheat-sheet)
