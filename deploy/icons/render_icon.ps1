# İlim Halkası Play Store ikonlarını logo.svg'deki rozet görünümünden yerel olarak üretir.
# Hilal yok; krem rozet, altın halka, sekiz zeytin noktası, kemer ve açık kitap.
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
    $graphics.ScaleTransform([single]$scale, [single]$scale)

    $background = [System.Drawing.Color]::FromArgb(0x16, 0x3D, 0x2B)
    $cream = [System.Drawing.Color]::FromArgb(0xF8, 0xF1, 0xE0)
    $oliveLine = [System.Drawing.Color]::FromArgb(0x4C, 0x5A, 0x3C)
    $gold = [System.Drawing.Color]::FromArgb(0xC6, 0x9C, 0x3A)
    $olive = [System.Drawing.Color]::FromArgb(0x61, 0x71, 0x4A)
    $darkOlive = [System.Drawing.Color]::FromArgb(0x2F, 0x3A, 0x24)
    $pageGold = [System.Drawing.Color]::FromArgb(0xD9, 0xBB, 0x78)

    $graphics.Clear($background)

    # Krem rozet
    $badge = [System.Drawing.RectangleF]::new(50, 50, 140, 140)
    $creamBrush = [System.Drawing.SolidBrush]::new($cream)
    $olivePen = [System.Drawing.Pen]::new($oliveLine, 2.5)
    $goldPen = [System.Drawing.Pen]::new($gold, 2)
    $graphics.FillEllipse($creamBrush, $badge)
    $graphics.DrawEllipse($olivePen, $badge)

    # Altın iç halka
    $graphics.DrawEllipse($goldPen, [System.Drawing.RectangleF]::new(59, 59, 122, 122))

    # Sekiz zeytin noktası
    $oliveBrush = [System.Drawing.SolidBrush]::new($olive)
    foreach ($p in @(@(172,120), @(156.8,156.8), @(120,172), @(83.2,156.8),
                     @(68,120), @(83.2,83.2), @(120,68), @(156.8,83.2))) {
        $graphics.FillEllipse($oliveBrush, [single]($p[0] - 5), [single]($p[1] - 5), 10, 10)
    }

    # Altın elmas
    $diamond = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $diamond.AddLine((New-PointF 120 64), (New-PointF 168 120))
    $diamond.AddLine((New-PointF 168 120), (New-PointF 120 176))
    $diamond.AddLine((New-PointF 120 176), (New-PointF 72 120))
    $diamond.CloseFigure()
    $diamondPen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(180, 0xC6, 0x9C, 0x3A), 1.6)
    $graphics.DrawPath($diamondPen, $diamond)
    $diamondPen.Dispose()
    $diamond.Dispose()

    # Dış kemer
    $arch = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $arch.AddLine((New-PointF 92 136), (New-PointF 92 104))
    $arch.AddBezier((New-PointF 92 104), (New-PointF 92 86), (New-PointF 104 72), (New-PointF 120 72))
    $arch.AddBezier((New-PointF 120 72), (New-PointF 136 72), (New-PointF 148 86), (New-PointF 148 104))
    $arch.AddLine((New-PointF 148 104), (New-PointF 148 136))
    $archPen = [System.Drawing.Pen]::new($gold, 4)
    $archPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $archPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $archPen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
    $graphics.DrawPath($archPen, $arch)
    $archPen.Dispose()
    $arch.Dispose()

    # İç kemer
    $innerArch = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $innerArch.AddLine((New-PointF 102 136), (New-PointF 102 106))
    $innerArch.AddBezier((New-PointF 102 106), (New-PointF 102 94), (New-PointF 110 84), (New-PointF 120 84))
    $innerArch.AddBezier((New-PointF 120 84), (New-PointF 130 84), (New-PointF 138 94), (New-PointF 138 106))
    $innerArch.AddLine((New-PointF 138 106), (New-PointF 138 136))
    $innerPen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(140, 0x4C, 0x5A, 0x3C), 2)
    $innerPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $innerPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $graphics.DrawPath($innerPen, $innerArch)
    $innerPen.Dispose()
    $innerArch.Dispose()

    # Açık kitap
    $book = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $book.AddBezier((New-PointF 80 145), (New-PointF 94 142), (New-PointF 108 142), (New-PointF 120 147))
    $book.AddBezier((New-PointF 120 147), (New-PointF 132 142), (New-PointF 146 142), (New-PointF 160 145))
    $book.AddLine((New-PointF 160 145), (New-PointF 160 168))
    $book.AddBezier((New-PointF 160 168), (New-PointF 146 165), (New-PointF 132 165), (New-PointF 120 170))
    $book.AddBezier((New-PointF 120 170), (New-PointF 108 165), (New-PointF 94 165), (New-PointF 80 168))
    $book.CloseFigure()
    $bookBrush = [System.Drawing.SolidBrush]::new($olive)
    $bookPen = [System.Drawing.Pen]::new($darkOlive, 1.5)
    $graphics.FillPath($bookBrush, $book)
    $graphics.DrawPath($bookPen, $book)
    $book.Dispose()

    # Sayfa çizgileri
    $pagePen = [System.Drawing.Pen]::new($pageGold, 1.4)
    $pagePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $pagePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $leftLine = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $leftLine.AddBezier((New-PointF 88 154), (New-PointF 98 152), (New-PointF 108 153), (New-PointF 116 157))
    $rightLine = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $rightLine.AddBezier((New-PointF 152 154), (New-PointF 142 152), (New-PointF 132 153), (New-PointF 124 157))
    $graphics.DrawPath($pagePen, $leftLine)
    $graphics.DrawPath($pagePen, $rightLine)
    $leftLine.Dispose()
    $rightLine.Dispose()
    $pagePen.Dispose()

    $creamBrush.Dispose()
    $olivePen.Dispose()
    $goldPen.Dispose()
    $oliveBrush.Dispose()
    $bookBrush.Dispose()
    $bookPen.Dispose()

    $graphics.Dispose()
    $bitmap.Save($output, [System.Drawing.Imaging.ImageFormat]::Png)
    $bitmap.Dispose()
    Write-Host "Uretildi: $output ($size x $size)"
}

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Draw-Icon 512 (Join-Path $root 'app-icon-512.png')
Draw-Icon 192 (Join-Path $root 'app-icon-192.png')
