Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap(1280, 640)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias

# Background gradient (dark blue)
$rect = New-Object System.Drawing.Rectangle(0, 0, 1280, 640)
$brushBg = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, [System.Drawing.Color]::FromArgb(15, 23, 42), [System.Drawing.Color]::FromArgb(49, 46, 129), 45)
$g.FillRectangle($brushBg, $rect)

# Accent border
$pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(192, 132, 252), 3)
$g.DrawRectangle($pen, 20, 20, 1240, 600)

# Title: NEXUSFORGE
$fontTitle = New-Object System.Drawing.Font("Arial", 72, [System.Drawing.FontStyle]::Bold)
$brushTitle = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(192, 132, 252))
$g.DrawString("NEXUSFORGE", $fontTitle, $brushTitle, 180, 200)

# Tagline
$fontTagline = New-Object System.Drawing.Font("Arial", 36)
$brushWhite = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(226, 232, 240))
$g.DrawString("AI Developer Workflows That Ship", $fontTagline, $brushWhite, 180, 350)

# Subtitle
$fontSub = New-Object System.Drawing.Font("Arial", 20)
$brushLight = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(165, 180, 252))
$g.DrawString("50+ Prompt Templates  |  15 Automation Scripts  |  Free & Open Source", $fontSub, $brushLight, 180, 480)

# Platform
$fontPlatforms = New-Object System.Drawing.Font("Arial", 22)
$brushGray = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(148, 163, 184))
$g.DrawString("GitHub  |  Gumroad  |  Substack", $fontPlatforms, $brushGray, 180, 540)

$bmp.Save("C:/claudepro2/nexusforge/assets/social-preview.png", [System.Drawing.Imaging.ImageFormat]::Png)

# Cleanup
$g.Dispose()
$bmp.Dispose()
$brushBg.Dispose()
$pen.Dispose()
$fontTitle.Dispose()
$brushTitle.Dispose()
$fontTagline.Dispose()
$brushWhite.Dispose()
$fontSub.Dispose()
$brushLight.Dispose()
$fontPlatforms.Dispose()
$brushGray.Dispose()