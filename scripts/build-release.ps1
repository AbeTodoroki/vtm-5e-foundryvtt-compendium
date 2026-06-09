# Builds dist/module.zip and dist/module.json for GitHub Releases.
# Zip root folder MUST match module id (Foundry requirement).
$ErrorActionPreference = "Stop"
$ModuleId = "vampire-the-masquerade-5e-compendium"
$ModuleDir = Split-Path $PSScriptRoot -Parent
$Dist = Join-Path $ModuleDir "dist"
$Staging = Join-Path $Dist "staging"
$ModuleRoot = Join-Path $Staging $ModuleId

if (Test-Path $Dist) { Remove-Item -Recurse -Force $Dist }
New-Item -ItemType Directory -Path $ModuleRoot -Force | Out-Null

Copy-Item (Join-Path $ModuleDir "module.json") $ModuleRoot
if (Test-Path (Join-Path $ModuleDir "packs")) {
  Copy-Item -Recurse (Join-Path $ModuleDir "packs") (Join-Path $ModuleRoot "packs")
}
Copy-Item (Join-Path $ModuleDir "README.md") $ModuleRoot -ErrorAction SilentlyContinue
Copy-Item (Join-Path $ModuleDir "LICENSE") $ModuleRoot -ErrorAction SilentlyContinue

# Remove runtime LevelDB logs from staging
Get-ChildItem (Join-Path $ModuleRoot "packs") -Recurse -Include "LOG","LOG.old","*.log","LOCK" -ErrorAction SilentlyContinue |
  Remove-Item -Force -ErrorAction SilentlyContinue

Copy-Item (Join-Path $ModuleRoot "module.json") (Join-Path $Dist "module.json")
Compress-Archive -Path $ModuleRoot -DestinationPath (Join-Path $Dist "module.zip") -Force
Remove-Item -Recurse -Force $Staging

Write-Host "Created:"
Write-Host "  $(Join-Path $Dist 'module.json')"
Write-Host "  $(Join-Path $Dist 'module.zip')"
