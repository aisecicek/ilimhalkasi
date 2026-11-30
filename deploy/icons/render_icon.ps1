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
    $hall = [System.Drawing.Color]::FromArgb(0xEA, 0xE2, 0xD0)
    $dome = [System.Drawing.Color]::FromArgb(0x2E, 0x7D, 0x57)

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

    # Açık kitap (taban)
    $pageBrush = [System.Drawing.SolidBrush]::new($cream)
    $edgePen = [System.Drawing.Pen]::new($pageEdge, 1.2)
    $left = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $left.AddBezier((New-PointF 120 166), (New-PointF 108 158), (New-PointF 92 156), (New-PointF 76 158))
    $left.AddLine((New-PointF 76 158), (New-PointF 80 176))
    $left.AddBezier((New-PointF 80 176), (New-PointF 94 174), (New-PointF 108 176), (New-PointF 120 182))
    $left.CloseFigure()
    $right = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $right.AddBezier((New-PointF 120 166), (New-PointF 132 158), (New-PointF 148 156), (New-PointF 164 158))
    $right.AddLine((New-PointF 164 158), (New-PointF 160 176))
    $right.AddBezier((New-PointF 160 176), (New-PointF 146 174), (New-PointF 132 176), (New-PointF 120 182))
    $right.CloseFigure()
    $graphics.FillPath($pageBrush, $left)
    $graphics.DrawPath($edgePen, $left)
    $graphics.FillPath($pageBrush, $right)
    $graphics.DrawPath($edgePen, $right)
    $left.Dispose()
    $right.Dispose()
    $pageBrush.Dispose()
    $edgePen.Dispose()
    $spinePen = [System.Drawing.Pen]::new($gold, 2)
    $spinePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $spinePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $graphics.DrawLine($spinePen, (New-PointF 120 166), (New-PointF 120 182))
    $spinePen.Dispose()

    # Mescid-i Nebevi: minareler, salon, yeşil kubbe
    $hallBrush = [System.Drawing.SolidBrush]::new($hall)
    $goldPen = [System.Drawing.Pen]::new($gold, 1.2)
    $goldBrush = [System.Drawing.SolidBrush]::new($gold)
    $domeBrush = [System.Drawing.SolidBrush]::new($dome)
    $domePen = [System.Drawing.Pen]::new($gold, 1.6)

    foreach ($x in @(76, 156)) {
        $shaft = [System.Drawing.RectangleF]::new([single]$x, 112, 8, 46)
        $graphics.FillRectangle($hallBrush, $shaft)
        $graphics.DrawRectangle($goldPen, [int]$x, 112, 8, 46)
        $cap = [System.Drawing.Drawing2D.GraphicsPath]::new()
        $cap.AddLine((New-PointF $x 112), (New-PointF ($x + 4) 102))
        $cap.AddLine((New-PointF ($x + 4) 102), (New-PointF ($x + 8) 112))
        $cap.CloseFigure()
        $graphics.FillPath($hallBrush, $cap)
        $graphics.DrawPath($goldPen, $cap)
        $cap.Dispose()
        $graphics.FillRectangle($goldBrush, [single]($x - 1), 124, 10, 2)
        $graphics.FillRectangle($goldBrush, [single]($x - 1), 138, 10, 2)
    }

    $hallRect = [System.Drawing.RectangleF]::new(88, 134, 64, 24)
    $graphics.FillRectangle($hallBrush, $hallRect)
    $graphics.DrawRectangle($goldPen, 88, 134, 64, 24)
    foreach ($wx in @(99, 117, 135)) {
        $graphics.FillRectangle($goldBrush, [single]$wx, 140, 3, 8)
    }

    $domePath = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $domePath.AddArc([System.Drawing.RectangleF]::new(98, 112, 44, 44), 180, 180)
    $domePath.CloseFigure()
    $graphics.FillPath($domeBrush, $domePath)
    $graphics.DrawPath($domePen, $domePath)
    $domePath.Dispose()

    $finialPen = [System.Drawing.Pen]::new($gold, 2)
    $finialPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $finialPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $graphics.DrawLine($finialPen, (New-PointF 120 112), (New-PointF 120 104))
    $finialPen.Dispose()
    $graphics.FillEllipse($goldBrush, 118, 101, 4, 4)

    $hallBrush.Dispose()
    $goldPen.Dispose()
    $goldBrush.Dispose()
    $domeBrush.Dispose()
    $domePen.Dispose()

    $graphics.Dispose()
    $bitmap.Save($output, [System.Drawing.Imaging.ImageFormat]::Png)
    $bitmap.Dispose()
    Write-Host "Uretildi: $output ($size x $size)"
}

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Draw-Icon 512 (Join-Path $root 'app-icon-512.png')
Draw-Icon 192 (Join-Path $root 'app-icon-192.png')
