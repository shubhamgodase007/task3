param(
    [string]$remoteUrl = "",
    [string]$branch = "main"
)

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git not found in PATH. Install Git and re-run this script."
    exit 1
}

if ([string]::IsNullOrWhiteSpace($remoteUrl)) {
    Write-Host "No remote URL provided. Create a repository on GitHub and pass its HTTPS URL as -remoteUrl 'https://github.com/username/repo.git'"
    exit 1
}

Push-Location -Path (Join-Path $PSScriptRoot "..")

if (-not (Test-Path .git)) {
    git init
    git add .
    git commit -m "chore: initial commit"
    git branch -M $branch
    git remote add origin $remoteUrl
    git push -u origin $branch
    Write-Host "Repository initialized and pushed to $remoteUrl"
} else {
    Write-Host "Repository already initialized. Adding remote and pushing commit if needed."
    git add .
    git commit -m "chore: update commit" || Write-Host "No changes to commit"
    git remote remove origin -ErrorAction SilentlyContinue
    git remote add origin $remoteUrl
    git push -u origin $branch
}

Pop-Location
