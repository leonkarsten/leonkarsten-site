# Copies the latest Gut Check build into the site.
# Run from the site folder:  .\scripts\import-gut-check.ps1
# Optionally pass a different source:  .\scripts\import-gut-check.ps1 -Source "D:\path\to\gut-check"

param(
  [string]$Source = "$HOME\Documents\gut-check",
  [switch]$Build
)

$ErrorActionPreference = "Stop"
$site = Split-Path -Parent $PSScriptRoot
$dest = Join-Path $site "public\apps\gut-check"

if ($Build) {
  Write-Host "Building Gut Check in $Source ..."
  Push-Location $Source
  try { npm run build } finally { Pop-Location }
}

$built = Join-Path $Source "dist\index.html"
if (-not (Test-Path $built)) {
  throw "No build found at $built. Run with -Build, or run 'npm run build' in the Gut Check folder first."
}

New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item $built (Join-Path $dest "index.html") -Force
Write-Host "Copied $built -> $dest\index.html"
Write-Host "Commit and push the site to deploy."
