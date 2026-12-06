# Original Tool Palette badges. Does not regenerate the runtime icon masks.
param([string]$DelphiRoot = $env:DELPHI_ROOT)
$ErrorActionPreference = 'Stop'
if (-not $DelphiRoot) { $DelphiRoot = (Get-ItemProperty 'HKCU:\Software\Embarcadero\BDS\37.0').RootDir }
Add-Type -AssemblyName System.Drawing
$target = Join-Path (Split-Path -Parent $PSScriptRoot) 'resources\palette'
New-Item -ItemType Directory -Force $target | Out-Null
$names = [ordered]@{TRHEMCARD='C';TRHEMBUTTON='B';TRHEMSEARCHBOX='S';TRHEMTABBAR='T';TRHEMPAGINATION='P';TRHEMSTATUSINDICATOR='!';TRHEMFORMFIELD='F';TRHEMIMAGEPICKER='I';TRHEMDATAGRID='G'}
$rc = @()
foreach ($entry in $names.GetEnumerator()) {
  $bitmap = New-Object System.Drawing.Bitmap(24,24,[System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
  $font = New-Object System.Drawing.Font('Segoe UI',12,[System.Drawing.FontStyle]::Bold)
  try {
    $graphics.Clear([System.Drawing.Color]::FromArgb(15,118,110))
    $graphics.DrawString($entry.Value,$font,[System.Drawing.Brushes]::White,4,1)
    $bitmap.SetPixel(0,23,[System.Drawing.Color]::Magenta) # Delphi uses the lower-left pixel as transparency key.
    $bitmap.Save((Join-Path $target "$($entry.Key).bmp"),[System.Drawing.Imaging.ImageFormat]::Bmp)
  } finally { $font.Dispose(); $graphics.Dispose(); $bitmap.Dispose() }
  $rc += "$($entry.Key) BITMAP `"palette/$($entry.Key).bmp`""
}
$rc | Set-Content (Join-Path $target '..\RhemaVCL.Palette.rc') -Encoding ASCII
Push-Location (Join-Path $target '..')
try {
  & (Join-Path $DelphiRoot 'bin\brcc32.exe') '-foRhemaVCL.Palette.dcr' 'RhemaVCL.Palette.rc'
  if ($LASTEXITCODE -ne 0) { throw 'Palette resource compilation failed.' }
} finally { Pop-Location }
