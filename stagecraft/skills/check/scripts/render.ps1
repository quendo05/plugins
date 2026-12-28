<#
Exports slides as PNG through the installed PowerPoint, builds one overview image,
and reports what can be measured: text that doesn't fit, small text, shapes outside
the slide, and lines that don't meet at the border between two slides.

powershell -NoProfile -ExecutionPolicy Bypass -File render.ps1 -Deck deck.pptx -Out png [-Slides 3,4] [-MinSize 18]

Works on a copy, so the deck can be open and is never changed.
#>
param(
  [Parameter(Mandatory)][string]$Deck,
  [Parameter(Mandatory)][string]$Out,
  [string]$Slides = '',
  [double]$MinSize = 18,
  [int]$Cols = 3
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$Deck = (Resolve-Path $Deck).Path
New-Item -ItemType Directory -Force $Out | Out-Null
$Out = (Resolve-Path $Out).Path
$want = @($Slides -split '[, ]+' | Where-Object { $_ } | ForEach-Object { [int]$_ })
$copy = Join-Path $env:TEMP ("stagecraft-" + [guid]::NewGuid().ToString('N') + ".pptx")

function Get-Shapes($shapes) {
  foreach ($h in $shapes) { if ($h.Type -eq 6) { Get-Shapes $h.GroupItems } else { $h } }
}
# Rows where something touches the left or right border of a slide image, as "center/height/color".
function Get-EdgeMarks([string]$png, [string]$side) {
  $bmp = New-Object Drawing.Bitmap $png
  try {
    $x = if ($side -eq 'left') { 0 } else { $bmp.Width - 1 }
    $bg = $bmp.GetPixel($x, 1); $start = -1; $marks = @()
    for ($y = 0; $y -lt $bmp.Height; $y++) {
      $c = $bmp.GetPixel($x, $y)
      $on = ([Math]::Abs($c.R - $bg.R) + [Math]::Abs($c.G - $bg.G) + [Math]::Abs($c.B - $bg.B)) -gt 60
      if ($on -and $start -lt 0) { $start = $y }
      if ($start -ge 0 -and (-not $on -or $y -eq $bmp.Height - 1)) {
        $m = $bmp.GetPixel($x, [int](($start + $y - 1) / 2))
        $marks += [pscustomobject]@{ Mid = ($start + $y - 1) / 2; Size = $y - $start; R = $m.R; G = $m.G; B = $m.B }
        $start = -1
      }
    }
    , $marks
  } finally { $bmp.Dispose() }
}

# One script at a time: PowerPoint is a single shared program.
$lock = New-Object Threading.Mutex($false, 'StagecraftPowerPoint')
try { [void]$lock.WaitOne(600000) } catch [Threading.AbandonedMutexException] { }
try {
  Copy-Item $Deck $copy -Force
  $was = [bool](Get-Process POWERPNT -ErrorAction SilentlyContinue)
  $app = New-Object -ComObject PowerPoint.Application
  $p = $app.Presentations.Open($copy, -1, 0, 0)
  try {
    $slideW = $p.PageSetup.SlideWidth; $slideH = $p.PageSetup.SlideHeight; $files = @()
    foreach ($s in $p.Slides) {
      $n = $s.SlideIndex
      if ($want.Count -and $want -notcontains $n) { continue }
      $f = Join-Path $Out ('{0:00}.png' -f $n)
      $s.Export($f, 'PNG', 1600, [int](1600 * $slideH / $slideW)); $files += $f
      foreach ($h in $s.Shapes) {
        if ($h.Left -lt -3 -or $h.Top -lt -3 -or $h.Left + $h.Width -gt $slideW + 3 -or $h.Top + $h.Height -gt $slideH + 3) { "slide $n outside: $($h.Name)" }
      }
      foreach ($h in (Get-Shapes $s.Shapes)) {
        if (-not $h.HasTextFrame -or -not $h.TextFrame.HasText) { continue }
        $r = $h.TextFrame.TextRange; $t = $r.Text.Trim(); if (-not $t) { continue }
        $t = ($t -replace '\s+', ' '); $t = $t.Substring(0, [Math]::Min(30, $t.Length))
        if ($r.BoundWidth -gt $h.Width + 2 -or $r.BoundHeight -gt $h.Height + 2) { "slide $n overflow: $($h.Name) '$t'" }
        elseif ($r.Paragraphs().Count -eq 1 -and $r.Lines().Count -gt 1 -and $h.Height -lt $r.Font.Size * 2.4) { "slide $n wraps: $($h.Name) '$t'" }
        $small = ($r.Runs() | ForEach-Object { $_.Font.Size } | Measure-Object -Minimum).Minimum
        if ($small -lt $MinSize) { "slide $n small ($small pt): $($h.Name) '$t'" }
      }
    }
    $total = $p.Slides.Count
  } finally { $p.Saved = -1; $p.Close(); if (-not $was -and $app.Presentations.Count -eq 0) { $app.Quit() } }
} finally { $lock.ReleaseMutex(); Remove-Item $copy -Force -ErrorAction SilentlyContinue }

# Seams: whatever leaves a slide on the right should enter the next one at the same height, size, and color.
for ($i = 0; $i -lt $files.Count - 1; $i++) {
  $a = [int][IO.Path]::GetFileNameWithoutExtension($files[$i]); $b = [int][IO.Path]::GetFileNameWithoutExtension($files[$i + 1])
  if ($b -ne $a + 1) { continue }
  $r = @(Get-EdgeMarks $files[$i] 'right' | Where-Object { $_.Size -lt 60 }); $l = @(Get-EdgeMarks $files[$i + 1] 'left' | Where-Object { $_.Size -lt 60 })
  if (-not $r.Count -and -not $l.Count) { continue }
  if ($r.Count -ne $l.Count) { "seam ${a}-${b}: $($r.Count) line(s) leave, $($l.Count) enter"; continue }
  for ($k = 0; $k -lt $r.Count; $k++) {
    $dc = [Math]::Abs($r[$k].R - $l[$k].R) + [Math]::Abs($r[$k].G - $l[$k].G) + [Math]::Abs($r[$k].B - $l[$k].B)
    if ([Math]::Abs($r[$k].Mid - $l[$k].Mid) -gt 2) { "seam ${a}-${b}: line leaves at $($r[$k].Mid) px and enters at $($l[$k].Mid) px, on a 1600 px wide image" }
    elseif ([Math]::Abs($r[$k].Size - $l[$k].Size) -gt 2) { "seam ${a}-${b}: line changes width from $($r[$k].Size) to $($l[$k].Size) px" }
    elseif ($dc -gt 40) { "seam ${a}-${b}: line changes color" }
  }
}

# Overview image
$tw = 640; $th = [int]($tw * $slideH / $slideW); $rows = [Math]::Ceiling($files.Count / $Cols)
$sheet = New-Object Drawing.Bitmap ($Cols * ($tw + 10) + 10), ($rows * ($th + 34) + 10)
$g = [Drawing.Graphics]::FromImage($sheet); $g.Clear([Drawing.Color]::DimGray); $g.InterpolationMode = 'HighQualityBicubic'
$font = New-Object Drawing.Font 'Segoe UI', 12
for ($i = 0; $i -lt $files.Count; $i++) {
  $im = [Drawing.Image]::FromFile($files[$i]); $x = 10 + ($i % $Cols) * ($tw + 10); $y = 10 + [Math]::Floor($i / $Cols) * ($th + 34)
  $g.DrawString([IO.Path]::GetFileNameWithoutExtension($files[$i]), $font, [Drawing.Brushes]::White, $x, $y)
  $g.DrawImage($im, $x, $y + 24, $tw, $th); $im.Dispose()
}
$sheet.Save((Join-Path $Out 'overview.png')); $g.Dispose(); $sheet.Dispose()
"$($files.Count) of $total slides -> $Out (overview.png)"
