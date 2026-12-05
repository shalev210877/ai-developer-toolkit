Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap(1280, 640)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::FromArgb(15, 23, 42))

$font = New-Object System.Drawing.Font("Arial", 72, [System.Drawing.FontStyle]::Bold)
$brush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(192, 132, 252))
$g.DrawString("NEXUSFORGE", $font, $brush, 350, 200)

$font2 = New-Object System.Drawing.Font("Arial", 36)
$brush2 = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.DrawString("AI Developer Workflows That Ship", $font2, $brush2, 280, 320)

$bmp.Save("C:/claudepro2/nexusforge/assets/cover.png", [System.Drawing.Imaging.ImageFormat]::Png)

$bmp2 = New-Object System.Drawing.Bitmap(600, 600)
$g2 = [System.Drawing.Graphics]::FromImage($bmp2)
$g2.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g2.Clear([System.Drawing.Color]::FromArgb(15, 23, 42))
$font3 = New-Object System.Drawing.Font("Arial", 40, [System.Drawing.FontStyle]::Bold)
$g2.DrawString("NF", $font3, $brush, 250, 250)
$bmp2.Save("C:/claudepro2/nexusforge/assets/thumbnail.png", [System.Drawing.Imaging.ImageFormat]::Png)

$g.Dispose()
$bmp.Dispose()
$g2.Dispose()
$bmp2.Dispose()