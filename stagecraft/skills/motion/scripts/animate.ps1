<#
Turns marks in shape names into real PowerPoint animations and removes the marks.

powershell -NoProfile -ExecutionPolicy Bypass -File animate.ps1 -Deck deck.pptx [-Plan motion.json]

Changes the deck in place. Run it once, right after the build. SKILL.md explains the marks and the plan file.
#>
param([Parameter(Mandatory)][string]$Deck, [string]$Plan = '')
$ErrorActionPreference = 'Stop'
$Deck = (Resolve-Path $Deck).Path
$inv = [Globalization.CultureInfo]::InvariantCulture
$todo = if ($Plan) { Get-Content $Plan -Raw -Encoding UTF8 | ConvertFrom-Json } else { $null }
$mark = '^(.*)@([a-z])([\d.]+)([cwa])([\d.]+)(?:#(\d+))?$'
$trigger = @{ c = 1; w = 2; a = 3 }                       # click, with previous, after previous
$wipe = @{ l = 4; r = 2; u = 3; d = 1 }                   # wipe that starts at the left, right, bottom, top
$other = @{ f = 10; z = 23; h = 21; x = 1; o = 10 }       # fade, zoom, wheel, appear, fade out
$enter = @{ none = 0; fade = 3849; push = 3853; morph = 3954 }

function Get-Length($pts) { $sum = 0.0; for ($k = 1; $k -lt $pts.Count; $k++) { $sum += [Math]::Sqrt([Math]::Pow($pts[$k][0] - $pts[$k - 1][0], 2) + [Math]::Pow($pts[$k][1] - $pts[$k - 1][1], 2)) }; $sum }

$lock = New-Object Threading.Mutex($false, 'StagecraftPowerPoint')
try { [void]$lock.WaitOne(600000) } catch [Threading.AbandonedMutexException] { }
try {
  $was = [bool](Get-Process POWERPNT -ErrorAction SilentlyContinue)
  $app = New-Object -ComObject PowerPoint.Application
  foreach ($q in $app.Presentations) { if ($q.FullName -eq $Deck) { throw "$Deck is open in PowerPoint. Close it or build under another name." } }
  $p = $app.Presentations.Open($Deck, 0, 0, 0)
  try {
    $W = $p.PageSetup.SlideWidth / 72; $H = $p.PageSetup.SlideHeight / 72
    foreach ($s in $p.Slides) {
      $n = $s.SlideIndex; $steps = @(); $groups = [ordered]@{}; $i = 0
      foreach ($sh in $s.Shapes) {
        $i++; $name = $sh.Name; $ms = @()
        while ($name -cmatch $mark) { $name = $Matches[1]; $ms = @(@{ kind = $Matches[2]; dur = $Matches[3]; trig = $Matches[4]; delay = $Matches[5]; order = $(if ($Matches[6]) { [int]$Matches[6] } else { 1000 }); z = $i }) + $ms }
        if ($name -match '@[a-z][\d.]+') { throw "slide ${n}: can't read the mark in '$name'" }
        if ($name -like '*|*') {
          $key = $name.Split('|')[0]; if (-not $groups.Contains($key)) { $groups[$key] = @{ parts = @(); ms = @() } }
          $sh.Name = "$key part $i"; $groups[$key].parts += $sh.Name; if (-not $groups[$key].ms.Count) { $groups[$key].ms = $ms }
        } else { if ($sh.Name -ne $name) { $sh.Name = $name }; foreach ($m in $ms) { $m.shape = $name; $m.id = $sh.Id; $steps += $m } }
      }
      foreach ($key in $groups.Keys) {
        $gr = $groups[$key]; $o = if ($gr.parts.Count -gt 1) { $s.Shapes.Range([string[]]$gr.parts).Group() } else { $s.Shapes.Item($gr.parts[0]) }
        $o.Name = $key; if (-not $o.AlternativeText) { $o.AlternativeText = $key }
        foreach ($m in $gr.ms) { $m.shape = $key; $m.id = $o.Id; $steps += $m }
      }
      foreach ($r in @($todo.paths | Where-Object { $_ -and $_.slide -eq $n })) {
        $pts = @($r.points); $stands = [int]$r.stands
        if ($stands -lt 0 -or $stands -ge $pts.Count) { throw "slide ${n}: '$($r.shape)' has no point number $stands" }
        $first = @{ kind = 'path'; shape = $r.shape; dur = "$(([double]$r.seconds).ToString($inv))"; trig = $(if ($r.start) { $r.start } else { 'w' }); delay = "$(([double]$r.delay).ToString($inv))"; order = $(if ($r.order) { [int]$r.order } else { -1 }); z = 5000; points = $pts; at = $pts[$stands]; loop = [bool]$r.loop }
        if ($first.loop -and $stands -gt 0) {
          # Finish the first run from where the shape stands. Jumping back to the start would be visible.
          $rest = @($pts[$stands..($pts.Count - 1)]); $sec = [double]$r.seconds * (Get-Length $rest) / (Get-Length $pts)
          $loop = $first.Clone(); $loop.z = 5001; $loop.trig = 'w'; $loop.delay = ([double]$r.delay + $sec).ToString($inv)
          $first.points = $rest; $first.loop = $false; $first.dur = $sec.ToString($inv)
          $steps += $first, $loop
        } else { $steps += $first }
      }
      $seq = $s.TimeLine.MainSequence
      foreach ($m in ($steps | Sort-Object { $_.order }, { $_.z })) {
        $sh = $null; if ($m.id) { foreach ($c in $s.Shapes) { if ($c.Id -eq $m.id) { $sh = $c } } } else { foreach ($c in $s.Shapes) { if ($c.Name -eq $m.shape) { $sh = $c } } }
        if (-not $sh) { throw "slide ${n}: there is no shape named '$($m.shape)'" }
        $dur = [double]::Parse($m.dur, $inv); $t = $trigger["$($m.trig)"]
        if (-not $t) { throw "slide ${n}: '$($m.trig)' is not a start. Use c, w, or a." }
        if ($m.kind -eq 'path') {
          $x = $seq.AddEffect($sh, 149, 0, $t)
          $pts = @($m.points); $at = $m.at; $d = ''
          foreach ($q in $pts) { $d += $(if ($d) { ' L ' } else { 'M ' }) + (($q[0] - $at[0]) / $W).ToString('0.0000', $inv) + ' ' + (($q[1] - $at[1]) / $H).ToString('0.0000', $inv) }
          $x.Behaviors.Item(1).MotionEffect.Path = $d; $x.Timing.SmoothStart = 0; $x.Timing.SmoothEnd = 0
          if ($m.loop) { $x.Timing.RepeatCount = 9999 }
        } elseif ($wipe.ContainsKey($m.kind)) { $x = $seq.AddEffect($sh, 22, 0, $t); $x.EffectParameters.Direction = $wipe[$m.kind] }
        elseif ($other.ContainsKey($m.kind)) { $x = $seq.AddEffect($sh, $other[$m.kind], 0, $t); if ($m.kind -eq 'o') { $x.Exit = -1 } }
        else { throw "slide ${n}: '$($m.kind)' is not a movement" }
        if ($m.kind -ne 'x') { $x.Timing.Duration = $dur }
        $x.Timing.TriggerDelayTime = [double]::Parse($m.delay, $inv)
      }
      $e = if ($todo.transitions) { $todo.transitions."$n"; } else { $null }
      if (-not $e -and $todo.transitions) { $e = $todo.transitions.all }
      if ($e -and $n -gt 1) { if (-not $enter.ContainsKey($e)) { throw "slide ${n}: '$e' is not a transition" }; $s.SlideShowTransition.EntryEffect = $enter[$e]; if ($e -ne 'none') { $s.SlideShowTransition.Duration = 0.9 } }
      $clicks = 0; foreach ($x in $seq) { if ($x.Timing.TriggerType -eq 1) { $clicks++ } }
      if ($seq.Count) { "slide ${n}: $($seq.Count) movements, $clicks click(s)" }
    }
    $p.Save()
  } finally { $p.Saved = -1; $p.Close(); if (-not $was -and $app.Presentations.Count -eq 0) { $app.Quit() } }
  # PowerPoint's object model can only count repeats. "Until the end of the slide" has to be written into the file.
  Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
  $zip = [IO.Compression.ZipFile]::Open($Deck, 'Update')
  try {
    foreach ($e in @($zip.Entries | Where-Object { $_.FullName -match '^ppt/slides/slide\d+\.xml$' })) {
      $rd = New-Object IO.StreamReader $e.Open(); $xml = $rd.ReadToEnd(); $rd.Dispose()
      if ($xml -notmatch 'repeatCount="9999000"') { continue }
      $name = $e.FullName; $e.Delete(); $wr = New-Object IO.StreamWriter ($zip.CreateEntry($name).Open()), (New-Object Text.UTF8Encoding $false)
      $wr.Write($xml.Replace('repeatCount="9999000"', 'repeatCount="indefinite"')); $wr.Dispose()
    }
  } finally { $zip.Dispose() }
} finally { $lock.ReleaseMutex() }
