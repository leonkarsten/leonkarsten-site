# Copies the latest Statement Studio build into the site.
# Run from the site folder:  .\scripts\import-statement-studio.ps1
# Optionally pass a different source:  .\scripts\import-statement-studio.ps1 -Source "D:\path\to\statement-studio"

param(
  [string]$Source = "$HOME\Documents\statement-studio",
  [switch]$Build
)

$ErrorActionPreference = "Stop"
$site = Split-Path -Parent $PSScriptRoot
$dest = Join-Path $site "public\apps\statement-studio"

if ($Build) {
  Write-Host "Building Statement Studio in $Source ..."
  Push-Location $Source
  try { npm run build } finally { Pop-Location }
}

$built = Join-Path $Source "dist\index.html"
if (-not (Test-Path $built)) {
  throw "No build found at $built. Run with -Build, or run 'npm run build' in the Statement Studio folder first."
}

New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item $built (Join-Path $dest "index.html") -Force
Write-Host "Copied $built -> $dest\index.html"
Write-Host "Commit and push the site to deploy."
