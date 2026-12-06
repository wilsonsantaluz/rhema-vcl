param([switch]$WhatIf, [ValidatePattern('^[A-Za-z][A-Za-z0-9_]*$')][string]$IdeProfile = 'BDS')
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$manifest = Join-Path $root "build\installed-$IdeProfile.json"
if (-not (Test-Path $manifest)) { Write-Host 'No Rhema registration owned by this checkout.'; exit 0 }
if (Get-Process bds -ErrorAction SilentlyContinue) { throw 'Close Delphi before uninstalling.' }
$state = Get-Content $manifest -Raw | ConvertFrom-Json
if ($state.IdeProfile -ne $IdeProfile) { throw 'Install manifest profile mismatch.' }
$expected = Join-Path $root 'build\Win32\bpl\RhemaVCLD370.bpl'
if ($state.RhemaDesign -ne $expected) { throw 'Unexpected registration path in install manifest.' }
$key = "HKCU:\Software\Embarcadero\$IdeProfile\37.0\Known Packages"
if ($WhatIf) { Write-Host "Would unregister only $expected"; exit 0 }
if (Test-Path $key) { Remove-ItemProperty $key -Name $expected -ErrorAction SilentlyContinue }
Remove-Item -LiteralPath $manifest
Write-Host 'Rhema unregistered. Virtual TreeView and all files were preserved.'
