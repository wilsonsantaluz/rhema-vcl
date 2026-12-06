param([string]$DelphiRoot = $env:DELPHI_ROOT)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if (-not $DelphiRoot) { $DelphiRoot = 'C:\Program Files (x86)\Embarcadero\Studio\37.0' }
$rsvars = Join-Path $DelphiRoot 'bin\rsvars.bat'
if (-not (Test-Path $rsvars)) { throw 'Delphi 13 not found' }
& python (Join-Path $PSScriptRoot 'icons.py') svg
if ($LASTEXITCODE -ne 0) { throw 'SVG generation failed' }
$out = Join-Path $root 'build\icons'
$tool = Join-Path $out 'tool'
New-Item -ItemType Directory -Force $tool | Out-Null
$toolsDir = Join-Path $root 'tools'
& cmd.exe /d /s /c "call \`"$rsvars\`" && cd /d \`"$toolsDir\`" && dcc32 -B -Q -NS\`"System;System.Win;Winapi;Vcl\`" -U\`"$DelphiRoot\lib\win32\release\`" -E\`"$tool\`" -N0\`"$tool\`" IconRasterizer.dpr"
if ($LASTEXITCODE -ne 0) { throw 'Compile rasterizer failed' }
Copy-Item (Join-Path $DelphiRoot 'Redist\win32\sk4d.dll') (Join-Path $tool 'sk4d.dll') -Force
& (Join-Path $tool 'IconRasterizer.exe') (Join-Path $out 'svg') (Join-Path $out 'png')
if ($LASTEXITCODE -ne 0) { throw 'Rasterizer failed' }
& python (Join-Path $PSScriptRoot 'icons.py') res
if ($LASTEXITCODE -ne 0) { throw 'Resource generation failed' }
Write-Host 'Generated source/RhemaVCL.Icons.res'
