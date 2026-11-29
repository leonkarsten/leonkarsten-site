# Copies the latest Money Matters build into the site.
# Money Matters is built in the Finance Studio repo (dist-money/money.html).
# Run from the site folder:  .\scripts\import-money-matters.ps1
# Optionally pass a different source:  .\scripts\import-money-matters.ps1 -Source "D:\path\to\finance-studio"

param(
  [string]$Source = "$HOME\Documents\finance-studio",
  [switch]$Build
)

$ErrorActionPreference = "Stop"
$site = Split-Path -Parent $PSScriptRoot
$dest = Join-Path $site "public\apps\money-matters"

if ($Build) {
  Write-Host "Building Money Matters in $Source ..."
  Push-Location $Source
  try { npm run build:money } finally { Pop-Location }
}

$built = Join-Path $Source "dist-money\money.html"
if (-not (Test-Path $built)) {
  throw "No build found at $built. Run with -Build, or run 'npm run build:money' in the Finance Studio folder first."
}

New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item $built (Join-Path $dest "index.html") -Force
Write-Host "Copied $built -> $dest\index.html"
Write-Host "Commit and push the site to deploy."
