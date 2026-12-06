param([ValidateSet('Tests','Gallery','Demo')][string]$Target = 'Tests', [switch]$Run, [string]$Category)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$stateFile = Join-Path $root 'build\environment.json'
if (-not (Test-Path $stateFile)) { throw 'Run scripts/install.ps1 first.' }
$state = Get-Content $stateFile -Raw | ConvertFrom-Json
$projects = @{ Tests='tests\RhemaVCL.Tests'; Gallery='samples\ComponentGallery\RhemaVCL.ComponentGallery'; Demo='samples\InteractiveGallery\RhemaVCL.InteractiveGallery' }
$project = Join-Path $root ($projects[$Target] + '.dproj')
$rsvars = Join-Path $state.DelphiRoot 'bin\rsvars.bat'
& cmd.exe /d /s /c "call `"$rsvars`" && msbuild `"$project`" /t:Build /p:Config=Release /p:Platform=Win32 /v:minimal /nologo"
if ($LASTEXITCODE -ne 0) { throw "Build failed: $Target" }
if ($Run) {
  $env:PATH = "$($state.Bpl);$($state.DelphiRoot)\bin;$env:PATH"
  $exe = Join-Path $root ('build\Win32\bin\' + [IO.Path]::GetFileName($projects[$Target]) + '.exe')
  if ($Target -eq 'Tests') {
    $arguments = @('--exitbehavior:Continue', "--xml:$(Join-Path $root 'build\test-results.xml')")
    if ($Category) { $arguments += "--include:$Category" }
    & $exe @arguments
  } else { & $exe }
  if ($LASTEXITCODE -ne 0) { throw "$Target failed ($LASTEXITCODE)." }
}
