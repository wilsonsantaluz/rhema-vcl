param([switch]$InstallIde, [string]$DelphiRoot = $env:DELPHI_ROOT)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if (-not $DelphiRoot) { $DelphiRoot = 'C:\Program Files (x86)\Embarcadero\Studio\37.0' }
$rsvars = Join-Path $DelphiRoot 'bin\rsvars.bat'
if (-not (Test-Path $rsvars)) { throw "Delphi 13 not found: $DelphiRoot" }
if ($InstallIde -and (Get-Process bds -ErrorAction SilentlyContinue)) { throw 'Close Delphi IDE before registration' }
$version = '37.0'
$common = Join-Path $env:PUBLIC "Documents\Embarcadero\Studio\$version"
$bpl = Join-Path $common 'Bpl'
$dcp = Join-Path $common 'Dcp'
$dep = Join-Path $root 'build\deps\Virtual-TreeView'
$lock = Get-Content (Join-Path $root 'dependencies\virtualtreeview.lock.json') -Raw | ConvertFrom-Json
if (-not (Test-Path (Join-Path $dep '.git'))) {
  New-Item -ItemType Directory -Force (Split-Path $dep) | Out-Null
  & git clone --quiet --branch $lock.tag $lock.source $dep
  if ($LASTEXITCODE -ne 0) { throw 'Could not clone Virtual TreeView' }
}
$actual = (& git -C $dep rev-parse HEAD).Trim()
if ($actual -ne $lock.commit) { throw "Unexpected Virtual TreeView commit: $actual" }
if (& git -C $dep status --porcelain --untracked-files=no) { throw 'Virtual TreeView source modified locally' }
function Invoke-Delphi([string]$command) {
  & cmd.exe /d /s /c "call `"$rsvars`" && $command"
  if ($LASTEXITCODE -ne 0) { throw "Delphi command failed: $command" }
}
$vt = Join-Path $dep 'Packages\RAD Studio 10.4+'
foreach ($name in @('VirtualTreesR','VirtualTreesD')) {
  Invoke-Delphi "msbuild `"$(Join-Path $vt "$name.dproj")`" /t:Build /p:Config=Release /p:Platform=Win32 /v:minimal /nologo"
}
$dcu = Join-Path $root 'build\dcu'
New-Item -ItemType Directory -Force $dcu,$bpl,$dcp | Out-Null
$units = "$DelphiRoot\lib\win32\release;$dcp;$(Join-Path $vt 'Win32\Release')"
$pkgs = Join-Path $root 'packages'
foreach ($name in @('RhemaVCLR','RhemaVCLD')) {
  Invoke-Delphi "cd /d `"$pkgs`" && dcc32 -B -Q -NS`"System;System.Win;Winapi;Vcl;Vcl.Imaging;Data`" -U`"$units`" -LE`"$bpl`" -LN`"$dcp`" -N0`"$dcu`" $name.dpk"
}
Write-Host "Compiled packages in $bpl"
if ($InstallIde) {
  $key = "HKCU:\Software\Embarcadero\BDS\$version\Known Packages"
  if (-not (Test-Path $key)) { New-Item -Path $key -Force | Out-Null }
  foreach ($p in @(@('VirtualTreesD370.bpl','Virtual TreeView'),@('RhemaVCLD370.bpl','Rhema VCL Components'))) {
    $file = Join-Path $bpl $p[0]
    if (-not (Test-Path $file)) { throw "Missing design-time package: $file" }
    Set-ItemProperty -Path $key -Name $file -Value $p[1]
  }
  Write-Host 'Registered packages; restart Delphi'
}
