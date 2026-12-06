param([ValidatePattern('^[A-Za-z][A-Za-z0-9_]*$')][string]$IdeProfile = 'RhemaVCLValidation')
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$state = Get-Content (Join-Path $root 'build\environment.json') -Raw | ConvertFrom-Json
# Only this child process receives the local runtime BPL search path.
$env:PATH = "$($state.Bpl);$env:PATH"
& (Join-Path $state.DelphiRoot 'bin\bds.exe') "-r$IdeProfile" '-pDelphi'
