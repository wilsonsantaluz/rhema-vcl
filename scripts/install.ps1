param(
  [switch]$InstallIde,
  [string]$DelphiRoot = $env:DELPHI_ROOT,
  [string]$VirtualTreeRoot,
  [ValidatePattern('^[A-Za-z][A-Za-z0-9_]*$')][string]$IdeProfile = 'BDS'
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = Split-Path -Parent $PSScriptRoot
if (-not $DelphiRoot) {
  foreach ($key in @('HKCU:\Software\Embarcadero\BDS\37.0','HKLM:\SOFTWARE\WOW6432Node\Embarcadero\BDS\37.0')) {
    if (Test-Path $key) { $DelphiRoot = (Get-ItemProperty $key).RootDir; break }
  }
}
if (-not $DelphiRoot -or -not (Test-Path (Join-Path $DelphiRoot 'bin\dcc32.exe'))) { throw 'Delphi 13 (Studio 37.0) not found. Supply -DelphiRoot.' }
$rsvars = Join-Path $DelphiRoot 'bin\rsvars.bat'
$key = "HKCU:\Software\Embarcadero\$IdeProfile\37.0\Known Packages"
if (Get-Process bds -ErrorAction SilentlyContinue) { throw 'Close Delphi before rebuilding packages: loaded BPLs can be locked.' }
if ($InstallIde) {
  if (Test-Path $key) {
    $conflicts = (Get-Item $key).Property | Where-Object { $_ -match '(?i)RhemAliceFoodD.*\.bpl$' }
    if ($conflicts) { throw 'RhemAliceFood design package is registered. Shared TRhem class names can conflict. Resolve this installation with the owner before registering Rhema VCL.' }
  }
}
# All generated files stay local. Never overwrite a shared Virtual TreeView installation.
$out = Join-Path $root 'build\Win32'
$bpl = Join-Path $out 'bpl'; $dcp = Join-Path $out 'dcp'; $dcu = Join-Path $out 'dcu'
New-Item -ItemType Directory -Force $bpl,$dcp,$dcu | Out-Null
$lock = Get-Content (Join-Path $root 'dependencies\virtualtreeview.lock.json') -Raw | ConvertFrom-Json
if (-not $VirtualTreeRoot) {
  $VirtualTreeRoot = Join-Path $root 'build\deps\Virtual-TreeView'
  if (-not (Test-Path (Join-Path $VirtualTreeRoot '.git'))) {
    & git clone --quiet --branch $lock.tag $lock.source $VirtualTreeRoot
    if ($LASTEXITCODE -ne 0) { throw 'Could not obtain locked Virtual TreeView.' }
  }
}
$VirtualTreeRoot = (Resolve-Path -LiteralPath $VirtualTreeRoot).Path
$actual = & git -C $VirtualTreeRoot rev-parse HEAD
if ($LASTEXITCODE -ne 0 -or "$actual".Trim() -ne $lock.commit) { throw 'Virtual TreeView must match the lockfile commit (V8.5).' }
if (& git -C $VirtualTreeRoot status --porcelain --untracked-files=no) { throw 'Virtual TreeView has modified tracked sources.' }
function Invoke-Delphi([string]$command) {
  & cmd.exe /d /s /c "call `"$rsvars`" && $command"
  if ($LASTEXITCODE -ne 0) { throw "Delphi command failed ($LASTEXITCODE): $command" }
}
$projects = @{}
foreach ($name in $lock.packages) {
  # Discover actual package files, then select the upstream modern RAD Studio project.
  $candidates = @(Get-ChildItem -LiteralPath (Join-Path $VirtualTreeRoot 'Packages') -Filter "$name.dproj" -Recurse |
    Where-Object { $_.Directory.Name -eq 'RAD Studio 10.4+' })
  if ($candidates.Count -ne 1) { throw "Expected one modern $name project, found $($candidates.Count)." }
  $projects[$name] = $candidates[0].FullName
  Invoke-Delphi "msbuild `"$($projects[$name])`" /t:Build /p:Config=Release /p:Platform=Win32 /p:DCC_BplOutput=`"$bpl`" /p:DCC_DcpOutput=`"$dcp`" /p:DCC_DcuOutput=`"$dcu`" /p:DCC_UnitSearchPath=`"$dcp`" /v:minimal /nologo"
}
foreach ($name in @('RhemaVCLR','RhemaVCLD')) {
  Invoke-Delphi "msbuild `"$(Join-Path $root "packages\$name.dproj")`" /t:Build /p:Config=Release /p:Platform=Win32 /v:minimal /nologo"
}
$artifacts = @{}
foreach ($name in @('VirtualTreesR','VirtualTreesD','RhemaVCLR','RhemaVCLD')) {
  $matches = @(Get-ChildItem -LiteralPath $bpl -Filter "$($name)370.bpl")
  $compiled = Join-Path $dcp "$name.dcp"
  if ($matches.Count -ne 1 -or -not (Test-Path $compiled)) { throw "Missing BPL or DCP for $name." }
  $artifacts[$name] = $matches[0].FullName
}
$state = @{ DelphiRoot=$DelphiRoot; VirtualTreeRoot=$VirtualTreeRoot; Bpl=$bpl; Dcp=$dcp; Dcu=$dcu; Artifacts=$artifacts }
$state | ConvertTo-Json -Depth 5 | Set-Content (Join-Path $root 'build\environment.json') -Encoding UTF8
if ($InstallIde) {
  # Refuse replacement of another installation. Repeated registration of the same path is safe.
  if (-not (Test-Path $key)) { New-Item $key -Force | Out-Null }
  foreach ($name in @('VirtualTreesD','RhemaVCLD')) {
    $other = @((Get-Item $key).Property | Where-Object { [IO.Path]::GetFileName($_) -eq "$($name)370.bpl" -and $_ -ne $artifacts[$name] })
    if ($other.Count) { throw "Shared $name is already registered elsewhere. Build succeeded; registration was not changed." }
  }
  foreach ($name in @('VirtualTreesD','RhemaVCLD')) { Set-ItemProperty $key -Name $artifacts[$name] -Value $name }
  @{ RhemaDesign=$artifacts.RhemaVCLD; IdeProfile=$IdeProfile } | ConvertTo-Json | Set-Content (Join-Path $root "build\installed-$IdeProfile.json") -Encoding UTF8
  Write-Host "Registered in $IdeProfile. Start bds.exe -r$IdeProfile. Add source and Virtual TreeView Source to the project search path."
}
Write-Host "Build verified: $bpl"
