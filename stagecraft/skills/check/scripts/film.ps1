<#
Films a few slides through the installed PowerPoint and lays the frames out in one image,
so motion can be looked at without sitting in front of the slideshow.

powershell -NoProfile -ExecutionPolicy Bypass -File film.ps1 -Deck deck.pptx -Slides 4,5 -Out film [-Every 0.5] [-PerClick 3]

-PerClick is how many seconds the film waits before each click. A slide without clicks stays that long,
so raise it to see a loop go around more than once.
Works on a copy. Writes film.mp4 and frames.png into -Out.
#>
param(
  [Parameter(Mandatory)][string]$Deck,
  [Parameter(Mandatory)][string]$Slides,
  [Parameter(Mandatory)][string]$Out,
  [double]$Every = 0.5,
  [int]$PerClick = 3,
  [int]$Cols = 6,
  [int]$MaxFrames = 60
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing, System.Runtime.WindowsRuntime
$Deck = (Resolve-Path $Deck).Path
New-Item -ItemType Directory -Force $Out | Out-Null
$Out = (Resolve-Path $Out).Path; $mp4 = Join-Path $Out 'film.mp4'
$want = @($Slides -split '[, ]+' | Where-Object { $_ } | ForEach-Object { [int]$_ })
$copy = Join-Path $env:TEMP ("stagecraft-" + [guid]::NewGuid().ToString('N') + ".pptx")

$lock = New-Object Threading.Mutex($false, 'StagecraftPowerPoint')
try { [void]$lock.WaitOne(600000) } catch [Threading.AbandonedMutexException] { }
try {
  Copy-Item $Deck $copy -Force; if (Test-Path $mp4) { Remove-Item $mp4 -Force }
  $was = [bool](Get-Process POWERPNT -ErrorAction SilentlyContinue)
  $app = New-Object -ComObject PowerPoint.Application
  $p = $app.Presentations.Open($copy, 0, 0, 0)
  try {
    for ($i = $p.Slides.Count; $i -ge 1; $i--) { if ($want -notcontains $i) { $p.Slides.Item($i).Delete() } }
    if (-not $p.Slides.Count) { throw "None of the slides $Slides exist." }
    # PowerPoint films the first click at once, and the state before it would be missing. Hold every click back in the copy.
    foreach ($s in $p.Slides) {
      $hold = $false
      foreach ($x in $s.TimeLine.MainSequence) {
        if ($x.Timing.TriggerType -eq 1) { $hold = $true } elseif ($x.Timing.TriggerType -eq 3) { $hold = $false }
        if ($hold) { $x.Timing.TriggerDelayTime += $PerClick }
      }
    }
    $p.CreateVideo($mp4, $false, $PerClick, 540, 24, 70); $t = Get-Date
    while ($p.CreateVideoStatus -in 1, 2 -and ((Get-Date) - $t).TotalMinutes -lt 8) { Start-Sleep -Milliseconds 500 }
    if ($p.CreateVideoStatus -ne 3) { throw "PowerPoint did not finish the video (status $($p.CreateVideoStatus)). Try fewer slides." }
  } finally { $p.Saved = -1; $p.Close(); if (-not $was -and $app.Presentations.Count -eq 0) { $app.Quit() } }
} finally { $lock.ReleaseMutex(); Remove-Item $copy -Force -ErrorAction SilentlyContinue }

# Frames through the Windows media API, so nothing has to be installed.
[void][Windows.Storage.StorageFile, Windows.Storage, ContentType = WindowsRuntime]
[void][Windows.Media.Editing.MediaClip, Windows.Media.Editing, ContentType = WindowsRuntime]
[void][Windows.Media.Editing.MediaComposition, Windows.Media.Editing, ContentType = WindowsRuntime]
[void][Windows.Graphics.Imaging.ImageStream, Windows.Graphics, ContentType = WindowsRuntime]
$asTask = [WindowsRuntimeSystemExtensions].GetMethods() | Where-Object { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' } | Select-Object -First 1
function Wait-Op($op, $type) { $k = $asTask.MakeGenericMethod($type).Invoke($null, @($op)); $k.Wait(); $k.Result }
$file = Wait-Op ([Windows.Storage.StorageFile]::GetFileFromPathAsync($mp4)) ([Windows.Storage.StorageFile])
$clip = Wait-Op ([Windows.Media.Editing.MediaClip]::CreateFromFileAsync($file)) ([Windows.Media.Editing.MediaClip])
$comp = New-Object Windows.Media.Editing.MediaComposition
[void][Collections.Generic.ICollection[Windows.Media.Editing.MediaClip]].GetMethod('Add').Invoke($comp.Clips, @($clip))
$len = $comp.Duration.TotalSeconds
if ($len / $Every -gt $MaxFrames) { $Every = $len / $MaxFrames }
$times = @(for ($s = 0.05; $s -lt $len; $s += $Every) { $s })
$w = 400; $h = 225; $rows = [Math]::Ceiling($times.Count / $Cols); $inv = [Globalization.CultureInfo]::InvariantCulture
$bmp = New-Object Drawing.Bitmap ($Cols * ($w + 6)), ($rows * ($h + 24)); $g = [Drawing.Graphics]::FromImage($bmp); $g.Clear([Drawing.Color]::Black)
$font = New-Object Drawing.Font 'Segoe UI', 10
for ($i = 0; $i -lt $times.Count; $i++) {
  $img = Wait-Op ($comp.GetThumbnailAsync([TimeSpan]::FromSeconds($times[$i]), $w, $h, [Windows.Media.Editing.VideoFramePrecision]::NearestFrame)) ([Windows.Graphics.Imaging.ImageStream])
  $im = [Drawing.Image]::FromStream([IO.WindowsRuntimeStreamExtensions]::AsStreamForRead($img))
  $x = ($i % $Cols) * ($w + 6); $y = [Math]::Floor($i / $Cols) * ($h + 24)
  $g.DrawImage($im, $x, $y + 20, $w, $h); $g.DrawString($times[$i].ToString('0.0', $inv) + ' s', $font, [Drawing.Brushes]::White, $x, $y); $im.Dispose()
}
$bmp.Save((Join-Path $Out 'frames.png')); $g.Dispose(); $bmp.Dispose()
"$([Math]::Round($len, 1)) s, $($times.Count) frames, one every $([Math]::Round($Every, 2)) s -> $Out (film.mp4, frames.png)"
