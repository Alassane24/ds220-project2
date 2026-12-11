# Exports project2.ipynb to index.html and pushes it to GitHub Pages.
# Usage (from this folder):  .\publish.ps1 "what changed"
param([string]$Message = "Update analysis")
Set-Location $PSScriptRoot
py -m nbconvert --to html project2.ipynb --output index
if ($LASTEXITCODE -ne 0) { throw "nbconvert failed" }
git add -A
git commit -m $Message
git push
"Pushed. The site updates in about a minute."
