param()
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
& git -C $root diff --quiet HEAD
if ($LASTEXITCODE -ne 0) { throw 'Commit tracked changes before preparing the source archive.' }
$output = Join-Path $root 'build\rhema-vcl-0.1.0-source.zip'
New-Item -ItemType Directory -Force (Split-Path $output) | Out-Null
& git -C $root archive --format=zip --prefix=rhema-vcl-0.1.0/ --output=$output HEAD
if ($LASTEXITCODE -ne 0) { throw 'Source archive creation failed.' }
Write-Host "Prepared locally: $output. No release or tag was published."
