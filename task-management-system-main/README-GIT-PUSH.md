Prepare and push the repository to GitHub

1) Create a new GitHub repository (no README) or use an existing one. Copy its HTTPS URL (e.g. https://github.com/username/repo.git).

2) Run the included PowerShell script from the `task-management-system-main` root:

```powershell
# Provide the remote URL and optional branch name (default: main)
.\scripts\init-and-push.ps1 -remoteUrl "https://github.com/username/repo.git" -branch "main"
```

3) If you don't have `git` installed, install it: https://git-scm.com/downloads

Notes:
- The script will `git init`, add all files, make an initial commit, set the branch, add the remote, and push.
- If the repo already has a `.git` folder, it will add and commit changes, then set the remote and push.
