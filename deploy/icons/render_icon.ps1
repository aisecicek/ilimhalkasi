# İlim Halkası Play Store ikonlarını vektör tanımdan yerel olarak üretir.
# Hilal yok; kemer + açık kitap 66dp güvenli daire içinde merkezlidir.
Add-Type -AssemblyName System.Drawing

function New-PointF([double]$x, [double]$y) {
    return [System.Drawing.PointF]::new([single]$x, [single]$y)
}

function Draw-Icon([int]$size, [string]$output) {
    $scale = $size / 240.0
    $bitmap = [System.Drawing.Bitmap]::new($size, $size)
    $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
    $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
    $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $graphics.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    # 1.05x büyütme, pivot (120,116): 66dp güvenli daireyi aşmadan daha dolgun görünüm.
    $artScale = $scale * 1.05
    $graphics.ScaleTransform([single]$artScale, [single]$artScale)
    $graphics.TranslateTransform([single]($size / 2.0 - 120 * $artScale), [single]($size / 2.0 - 116 * $artScale))

    $green = [System.Drawing.Color]::FromArgb(0x16, 0x3D, 0x2B)
    $greenInner = [System.Drawing.Color]::FromArgb(0x1E, 0x52, 0x3A)
    $gold = [System.Drawing.Color]::FromArgb(0xC6, 0x9C, 0x3A)
    $goldSoft = [System.Drawing.Color]::FromArgb(180, 0xC6, 0x9C, 0x3A)
    $cream = [System.Drawing.Color]::FromArgb(0xFA, 0xF7, 0xF0)
    $pageEdge = [System.Drawing.Color]::FromArgb(0xC8, 0xBF, 0xA8)

    # Zemin
    $graphics.Clear($green)

    # Kemer içi hafif açık zemin
    $panel = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $panel.AddLine((New-PointF 72 176), (New-PointF 72 122))
    $panel.AddBezier((New-PointF 72 122), (New-PointF 72 96), (New-PointF 92 68), (New-PointF 120 64))
    $panel.AddBezier((New-PointF 120 64), (New-PointF 148 68), (New-PointF 168 96), (New-PointF 168 122))
    $panel.AddLine((New-PointF 168 122), (New-PointF 168 176))
    $panel.CloseFigure()
    $panelBrush = [System.Drawing.SolidBrush]::new($greenInner)
    $graphics.FillPath($panelBrush, $panel)
    $panelBrush.Dispose()
    $panel.Dispose()

    # Altın kemer
    $arch = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $arch.AddLine((New-PointF 64 176), (New-PointF 64 120))
    $arch.AddBezier((New-PointF 64 120), (New-PointF 64 88), (New-PointF 88 58), (New-PointF 120 54))
    $arch.AddBezier((New-PointF 120 54), (New-PointF 152 58), (New-PointF 176 88), (New-PointF 176 120))
    $arch.AddLine((New-PointF 176 120), (New-PointF 176 176))
    $archPen = [System.Drawing.Pen]::new($gold, 7)
    $archPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $archPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $archPen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
    $graphics.DrawPath($archPen, $arch)
    $archPen.Dispose()
    $arch.Dispose()

    # Açık kitap - sol sayfa
    $left = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $left.AddBezier((New-PointF 120 156), (New-PointF 104 144), (New-PointF 84 140), (New-PointF 66 142))
    $left.AddLine((New-PointF 66 142), (New-PointF 70 176))
    $left.AddBezier((New-PointF 70 176), (New-PointF 88 174), (New-PointF 106 178), (New-PointF 120 188))
    $left.CloseFigure()
    $pageBrush = [System.Drawing.SolidBrush]::new($cream)
    $edgePen = [System.Drawing.Pen]::new($pageEdge, 1.4)
    $graphics.FillPath($pageBrush, $left)
    $graphics.DrawPath($edgePen, $left)
    $left.Dispose()

    # Açık kitap - sağ sayfa
    $right = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $right.AddBezier((New-PointF 120 156), (New-PointF 136 144), (New-PointF 156 140), (New-PointF 174 142))
    $right.AddLine((New-PointF 174 142), (New-PointF 170 176))
    $right.AddBezier((New-PointF 170 176), (New-PointF 152 174), (New-PointF 134 178), (New-PointF 120 188))
    $right.CloseFigure()
    $graphics.FillPath($pageBrush, $right)
    $graphics.DrawPath($edgePen, $right)
    $right.Dispose()
    $pageBrush.Dispose()
    $edgePen.Dispose()

    # Sırt ve sayfa kıvrımları
    $spinePen = [System.Drawing.Pen]::new($gold, 2.4)
    $spinePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $spinePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $graphics.DrawLine($spinePen, (New-PointF 120 156), (New-PointF 120 188))
    $spinePen.Dispose()

    $softPen = [System.Drawing.Pen]::new($goldSoft, 1.2)
    $leftLine = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $leftLine.AddBezier((New-PointF 78 150), (New-PointF 92 151), (New-PointF 104 155), (New-PointF 114 161))
    $rightLine = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $rightLine.AddBezier((New-PointF 162 150), (New-PointF 148 151), (New-PointF 136 155), (New-PointF 126 161))
    $graphics.DrawPath($softPen, $leftLine)
    $graphics.DrawPath($softPen, $rightLine)
    $softPen.Dispose()
    $leftLine.Dispose()
    $rightLine.Dispose()

    $graphics.Dispose()
    $bitmap.Save($output, [System.Drawing.Imaging.ImageFormat]::Png)
    $bitmap.Dispose()
    Write-Host "Uretildi: $output ($size x $size)"
}

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Draw-Icon 512 (Join-Path $root 'app-icon-512.png')
Draw-Icon 192 (Join-Path $root 'app-icon-192.png')
