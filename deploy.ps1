param([Parameter(Mandatory=$true)][string]$User,[string]$Repo="learn4u.tech")
Set-Location $PSScriptRoot
if (-not (Test-Path .git)) { git init; git branch -M main }
git add .
git commit -m "Publish learn4u.tech" 2>$null
git remote remove origin 2>$null
git remote add origin "https://github.com/$User/$Repo.git"
git push -u origin main
Write-Host "Done. Now enable Pages: https://github.com/$User/$Repo/settings/pages"
