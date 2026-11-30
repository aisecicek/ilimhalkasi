# İlim Halkası app ikonları: kullanıcının ilk logosu referans alınarak kare formata uyarlanmış vektör çizim.
# Koyu yeşil zemin, sivri kemer, yeşil kubbe + 2 minare, ön planda açık kitap, altta altın yay.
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

    $bgOuter = [System.Drawing.Color]::FromArgb(0x1F, 0x4D, 0x3D)
    $bgInner = [System.Drawing.Color]::FromArgb(0x16, 0x3D, 0x2B)
    $cream = [System.Drawing.Color]::FromArgb(0xFA, 0xF7, 0xF0)
    $gold = [System.Drawing.Color]::FromArgb(0xC6, 0x9C, 0x3A)
    $goldBright = [System.Drawing.Color]::FromArgb(0xD4, 0xAF, 0x37)
    $pageEdge = [System.Drawing.Color]::FromArgb(0xC8, 0xBF, 0xA8)
    $hall = [System.Drawing.Color]::FromArgb(0x2E, 0x6B, 0x4A)
    $minaret = [System.Drawing.Color]::FromArgb(0xEA, 0xE2, 0xD0)
    $dome = [System.Drawing.Color]::FromArgb(0x2E, 0x7D, 0x57)

    $graphics.Clear($bgOuter)

    # Sivri kemer çerçevesi
    $arch = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $arch.AddLine((New-PointF 120 48), (New-PointF 68 134))
    $arch.AddBezier((New-PointF 120 48), (New-PointF 112 66), (New-PointF 92 80), (New-PointF 80 98))
    $arch.AddBezier((New-PointF 80 98), (New-PointF 72 110), (New-PointF 68 122), (New-PointF 68 134))
    $arch.AddLine((New-PointF 68 134), (New-PointF 68 158))
    $arch.AddLine((New-PointF 68 158), (New-PointF 172 158))
    $arch.AddLine((New-PointF 172 158), (New-PointF 172 134))
    $arch.AddBezier((New-PointF 172 134), (New-PointF 172 122), (New-PointF 168 110), (New-PointF 160 98))
    $arch.AddBezier((New-PointF 160 98), (New-PointF 148 80), (New-PointF 128 66), (New-PointF 120 48))
    $arch.CloseFigure()
    $creamBrush = [System.Drawing.SolidBrush]::new($cream)
    $goldPen = [System.Drawing.Pen]::new($gold, 2.5)
    $graphics.FillPath($creamBrush, $arch)
    $graphics.DrawPath($goldPen, $arch)

    # Kemer içi zemin
    $inner = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $inner.AddLine((New-PointF 120 56), (New-PointF 76 132))
    $inner.AddBezier((New-PointF 120 56), (New-PointF 114 71), (New-PointF 96 84), (New-PointF 86 100))
    $inner.AddBezier((New-PointF 86 100), (New-PointF 79 111), (New-PointF 76 121), (New-PointF 76 132))
    $inner.AddLine((New-PointF 76 132), (New-PointF 76 156))
    $inner.AddLine((New-PointF 76 156), (New-PointF 164 156))
    $inner.AddLine((New-PointF 164 156), (New-PointF 164 132))
    $inner.AddBezier((New-PointF 164 132), (New-PointF 164 121), (New-PointF 161 111), (New-PointF 154 100))
    $inner.AddBezier((New-PointF 154 100), (New-PointF 144 84), (New-PointF 126 71), (New-PointF 120 56))
    $inner.CloseFigure()
    $innerBrush = [System.Drawing.SolidBrush]::new($bgInner)
    $graphics.FillPath($innerBrush, $inner)

    # Salon ve pencereler
    $hallBrush = [System.Drawing.SolidBrush]::new($hall)
    $brightBrush = [System.Drawing.SolidBrush]::new($goldBright)
    $graphics.FillRectangle($hallBrush, 94, 112, 52, 22)
    foreach ($wx in @(102, 118, 134)) {
        $graphics.FillRectangle($brightBrush, $wx, 118, 3, 8)
    }

    # Minareler
    $minaretBrush = [System.Drawing.SolidBrush]::new($minaret)
    $thinGold = [System.Drawing.Pen]::new($gold, 1.2)
    foreach ($x in @(82, 150)) {
        $graphics.FillRectangle($minaretBrush, [single]$x, 100, 8, 32)
        $graphics.DrawRectangle($thinGold, [int]$x, 100, 8, 32)
        $cap = [System.Drawing.Drawing2D.GraphicsPath]::new()
        $cap.AddLine((New-PointF $x 100), (New-PointF ($x + 4) 90))
        $cap.AddLine((New-PointF ($x + 4) 90), (New-PointF ($x + 8) 100))
        $cap.CloseFigure()
        $graphics.FillPath($minaretBrush, $cap)
        $graphics.DrawPath($thinGold, $cap)
        $cap.Dispose()
        $graphics.FillRectangle($brightBrush, [single]($x - 1), 106, 10, 2)
        $graphics.FillRectangle($brightBrush, [single]($x - 1), 120, 10, 2)
    }

    # Kubbe ve alem
    $domeBrush = [System.Drawing.SolidBrush]::new($dome)
    $domePen = [System.Drawing.Pen]::new($gold, 2)
    $domePath = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $domePath.AddArc([System.Drawing.RectangleF]::new(98, 90, 44, 44), 180, 180)
    $domePath.CloseFigure()
    $graphics.FillPath($domeBrush, $domePath)
    $graphics.DrawPath($domePen, $domePath)
    $domePath.Dispose()
    $finial = [System.Drawing.Pen]::new($goldBright, 2)
    $finial.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $finial.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $graphics.DrawLine($finial, (New-PointF 120 90), (New-PointF 120 82))
    $finial.Dispose()
    $graphics.FillEllipse($brightBrush, 118.5, 79.5, 3, 3)

    # Ön planda geniş açık kitap
    $pageBrush = [System.Drawing.SolidBrush]::new($cream)
    $edgePen = [System.Drawing.Pen]::new($pageEdge, 1.2)
    $left = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $left.AddBezier((New-PointF 120 136), (New-PointF 106 124), (New-PointF 86 122), (New-PointF 66 128))
    $left.AddLine((New-PointF 66 128), (New-PointF 70 160))
    $left.AddBezier((New-PointF 70 160), (New-PointF 88 156), (New-PointF 106 158), (New-PointF 120 166))
    $left.CloseFigure()
    $right = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $right.AddBezier((New-PointF 120 136), (New-PointF 134 124), (New-PointF 154 122), (New-PointF 174 128))
    $right.AddLine((New-PointF 174 128), (New-PointF 170 160))
    $right.AddBezier((New-PointF 170 160), (New-PointF 152 156), (New-PointF 134 158), (New-PointF 120 166))
    $right.CloseFigure()
    $graphics.FillPath($pageBrush, $left)
    $graphics.DrawPath($edgePen, $left)
    $graphics.FillPath($pageBrush, $right)
    $graphics.DrawPath($edgePen, $right)
    $left.Dispose()
    $right.Dispose()
    $spine = [System.Drawing.Pen]::new($gold, 2)
    $spine.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $spine.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $graphics.DrawLine($spine, (New-PointF 120 136), (New-PointF 120 166))
    $spine.Dispose()
    $soft = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(215, 0xC6, 0x9C, 0x3A), 1)
    $ll = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $ll.AddBezier((New-PointF 80 142), (New-PointF 92 138), (New-PointF 104 140), (New-PointF 113 146))
    $rl = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $rl.AddBezier((New-PointF 160 142), (New-PointF 148 138), (New-PointF 136 140), (New-PointF 127 146))
    $graphics.DrawPath($soft, $ll)
    $graphics.DrawPath($soft, $rl)
    $ll.Dispose(); $rl.Dispose(); $soft.Dispose()

    # Altta altın yay
    $arc = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $arc.AddBezier((New-PointF 84 166), (New-PointF 96 176), (New-PointF 108 180), (New-PointF 120 182))
    $arc.AddBezier((New-PointF 120 182), (New-PointF 132 180), (New-PointF 144 176), (New-PointF 156 166))
    $arcPen = [System.Drawing.Pen]::new($gold, 2.5)
    $arcPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $arcPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $graphics.DrawPath($arcPen, $arc)
    $arc.Dispose(); $arcPen.Dispose()

    $creamBrush.Dispose(); $goldPen.Dispose(); $innerBrush.Dispose(); $hallBrush.Dispose()
    $brightBrush.Dispose(); $minaretBrush.Dispose(); $thinGold.Dispose(); $domeBrush.Dispose()
    $domePen.Dispose(); $pageBrush.Dispose(); $edgePen.Dispose()

    $graphics.Dispose()
    $bitmap.Save($output, [System.Drawing.Imaging.ImageFormat]::Png)
    $bitmap.Dispose()
    Write-Host "Uretildi: $output ($size x $size)"
}

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Draw-Icon 512 (Join-Path $root 'app-icon-512.png')
Draw-Icon 192 (Join-Path $root 'app-icon-192.png')
