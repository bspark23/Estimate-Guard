# Fits every screenshot in marketplace/screenshots to 1840x900 (Marketplace size)
# without stretching: the image is scaled to fit and centred on a dark background.
# Run from the project folder:  powershell -File marketplace/fit-screenshots.ps1
Add-Type -AssemblyName System.Drawing
$dir = Join-Path $PSScriptRoot 'screenshots'
$W = 1840; $H = 900
Get-ChildItem $dir -Filter *.png | Where-Object { $_.Name -notlike '*-1840x900.png' } | ForEach-Object {
  $src = [System.Drawing.Image]::FromFile($_.FullName)
  $scale = [Math]::Min($W / $src.Width, $H / $src.Height)
  $w = [int]($src.Width * $scale); $h = [int]($src.Height * $scale)
  $out = New-Object System.Drawing.Bitmap $W, $H
  $g = [System.Drawing.Graphics]::FromImage($out)
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.Clear([System.Drawing.Color]::FromArgb(29, 33, 37))
  $g.DrawImage($src, [int](($W - $w) / 2), [int](($H - $h) / 2), $w, $h)
  $target = Join-Path $dir ($_.BaseName + '-1840x900.png')
  $out.Save($target, [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $out.Dispose(); $src.Dispose()
  "made $target"
}
