Add-Type -AssemblyName System.Drawing
$fishFiles = @(Get-ChildItem -LiteralPath 'D:\fishing\public\fish\BR' -Filter '*.png' | Sort-Object Name)
$tileWidth = 320
$tileHeight = 210
$columns = 5
$rows = [int][Math]::Ceiling($fishFiles.Count / $columns)
$sheet = [System.Drawing.Bitmap]::new($tileWidth * $columns, $tileHeight * $rows)
$graphics = [System.Drawing.Graphics]::FromImage($sheet)
$graphics.Clear([System.Drawing.Color]::FromArgb(235, 240, 244))
$graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$font = [System.Drawing.Font]::new('Arial', 11)
$results = @()
for ($index = 0; $index -lt $fishFiles.Count; $index++) {
  $fishFile = $fishFiles[$index]
  $bitmap = [System.Drawing.Bitmap]::new($fishFile.FullName)
  $transparent = 0
  $opaque = 0
  for ($y = 0; $y -lt $bitmap.Height; $y += 16) {
    for ($x = 0; $x -lt $bitmap.Width; $x += 16) {
      $alpha = $bitmap.GetPixel($x, $y).A
      if ($alpha -eq 0) { $transparent++ }
      if ($alpha -gt 240) { $opaque++ }
    }
  }
  if ($transparent -eq 0 -or $opaque -eq 0) { throw "Invalid alpha/content: $($fishFile.Name)" }
  $tileX = ($index % $columns) * $tileWidth
  $tileY = [int][Math]::Floor($index / $columns) * $tileHeight
  $scale = [Math]::Min(($tileWidth - 24) / $bitmap.Width, ($tileHeight - 40) / $bitmap.Height)
  $drawWidth = [int]($bitmap.Width * $scale)
  $drawHeight = [int]($bitmap.Height * $scale)
  $drawX = $tileX + [int](($tileWidth - $drawWidth) / 2)
  $drawY = $tileY + [int](($tileHeight - 30 - $drawHeight) / 2)
  $graphics.DrawImage($bitmap, $drawX, $drawY, $drawWidth, $drawHeight)
  $graphics.DrawString($fishFile.BaseName.Replace('-', ' '), $font, [System.Drawing.Brushes]::Black, $tileX + 8, $tileY + $tileHeight - 25)
  $results += [PSCustomObject]@{ Name=$fishFile.Name; Width=$bitmap.Width; Height=$bitmap.Height; TransparentSamples=$transparent; OpaqueSamples=$opaque }
  $bitmap.Dispose()
}
$sheet.Save('D:\fishing\tmp\br-fish-contact-sheet.jpg', [System.Drawing.Imaging.ImageFormat]::Jpeg)
$font.Dispose()
$graphics.Dispose()
$sheet.Dispose()
$results | Format-Table -AutoSize
Write-Output "Validated $($fishFiles.Count) transparent images."
