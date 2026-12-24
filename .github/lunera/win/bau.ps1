# Baut bis zur Zeitgrenze. Wird der Bau nicht fertig, sichert er den Zwischenstand für den nächsten Auftrag desselben Laufs.
param([Parameter(Mandatory = $true)][int]$Minuten, [switch]$NurEinrichten, [switch]$Weitergeben, [int]$Takt = 120)
$ErrorActionPreference = 'Stop'
$arbeit = $env:LUNERA_ARBEIT; $obj = $env:LUNERA_OBJ
$python = 'C:\mozilla-build\python3\python.exe'
$start = Get-Date
$ende = $start.AddMinutes($Minuten)
$script:platz = 9999; $script:speicher = 9999

function Write-Messung([string]$Was) {
  '{0}: {1:n0} min, am wenigsten frei {2:n1} GB Platz und {3:n1} GB zusagbarer Speicher, Bauordner {4:n1} GB' -f $Was, ((Get-Date) - $start).TotalMinutes, $script:platz, $script:speicher, ((Get-ChildItem $obj -Recurse -File -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum / 1GB) | ForEach-Object { "::notice title=Messwerte::$_" } | Out-Host
}

function Invoke-Mach([string]$Name, [string[]]$Befehl, [datetime]$Bis) {
  $log = "$arbeit/logs/$Name.txt"
  $p = Start-Process $python -ArgumentList (@('mach', '--no-interactive') + $Befehl) -NoNewWindow -PassThru -RedirectStandardOutput $log -RedirectStandardError "$log.fehler"
  $null = $p.Handle
  while (-not $p.WaitForExit($Takt * 1000)) {
    $p1 = (Get-PSDrive $arbeit.Substring(0, 1)).Free / 1GB; $s1 = (Get-CimInstance Win32_OperatingSystem).FreeVirtualMemory / 1MB
    $script:platz = [math]::Min($script:platz, $p1); $script:speicher = [math]::Min($script:speicher, $s1)
    '{0:HH:mm} {1}: frei {2:n1} GB, zusagbar {3:n1} GB | {4}' -f (Get-Date), $Name, $p1, $s1, (Get-Content $log -Tail 1) | Out-Host
    if ((Get-Date) -gt $Bis) {
      taskkill /T /F /PID $p.Id | Out-Null
      $p.WaitForExit()
      return 'zeit'
    }
  }
  Get-Content $log -Tail 40 | Out-Host
  Get-Content "$log.fehler" -Tail 20 | Out-Host
  if ($p.ExitCode) {
    Write-Messung "$Name gescheitert"
    $fehler = @(Select-String -Path $log, "$log.fehler" -Pattern 'error:|error\[|\*\*\*|FATAL|No space|out of memory|Error:' | Select-Object -Last 15 | ForEach-Object Line) + @(Get-Content $log -Tail 5)
    "::error title=$Name::" + (($fehler | ForEach-Object { $_.Replace('%', '%25') }) -join '%0A') | Out-Host
    throw "$Name beendet mit $($p.ExitCode)"
  }
  return 'fertig'
}

$stand = "$arbeit/stand/stand.tar.zst"
if (Test-Path $stand) {
  C:\Windows\System32\tar.exe --zstd -xf $stand -C $arbeit
  if ($LASTEXITCODE) { throw 'Zwischenstand nicht entpackt' }
  Remove-Item $stand
}
& $python .github/lunera/win/zeit.py $env:GITHUB_WORKSPACE
if ((Invoke-Mach 'configure' @('configure') $ende) -ne 'fertig') { throw 'configure zu langsam' }
& $python .github/lunera/win/zeit.py $env:MOZBUILD_STATE_PATH
if ($NurEinrichten) {
  '{0:n1} GB Werkzeuge, danach frei {1:n1} GB' -f ((Get-ChildItem $env:MOZBUILD_STATE_PATH -Recurse -File | Measure-Object Length -Sum).Sum / 1GB), ((Get-PSDrive $arbeit.Substring(0, 1)).Free / 1GB) | Add-Content "$arbeit/logs/system.txt"
  '::notice title=Messwerte::' + ((Get-Content "$arbeit/logs/system.txt") -join ' | ') | Out-Host
  return
}

if ((Invoke-Mach "bau-$(Get-Date -Format HHmm)" @('build') $ende) -eq 'zeit') {
  Write-Messung 'Zeitgrenze erreicht'
  if (-not $Weitergeben) { throw 'Nicht in der Höchstzeit fertig, abgebrochen' }
  # Was beim Abbruch gerade geschrieben wurde, kann halb fertig sein
  $grenze = (Get-Date).AddMinutes(-3)
  Get-ChildItem $obj -Recurse -File | Where-Object { $_.LastWriteTime -gt $grenze -and $_.Extension -in '.obj', '.lib', '.dll', '.exe', '.rlib', '.rmeta', '.pdb', '.pp', '.o' } | Remove-Item -Force
  New-Item -ItemType Directory -Force "$arbeit/stand" | Out-Null
  C:\Windows\System32\tar.exe --zstd --options zstd:compression-level=1,zstd:threads=0 -cf $stand -C $arbeit (Split-Path $obj -Leaf)
  if ($LASTEXITCODE) { throw 'Zwischenstand nicht gesichert' }
  '{0:n1} GB Zwischenstand' -f ((Get-Item $stand).Length / 1GB)
  'fertig=nein' | Out-File -Append -Encoding utf8 $env:GITHUB_OUTPUT
  return
}

Write-Messung "Bau $env:LUNERA_ART"
if (Test-Path "$arbeit/teile/Lunera Vault.exe") { Copy-Item "$arbeit/teile/Lunera Vault.exe" "$obj/dist/bin/Lunera Vault.exe" }
elseif ((Get-Content "$PSScriptRoot/auftrag.txt") -contains 'vault=ohne') {
  $liste = 'browser/installer/package-manifest.in'
  $neu = @(Get-Content $liste | Where-Object { $_ -ne '@BINPATH@/Lunera Vault.exe' })
  if ($neu.Count -ne @(Get-Content $liste).Count - 1) { throw 'Vault-Zeile in der Paketliste nicht gefunden' }
  Set-Content $liste $neu
} else { throw 'Lunera Vault.exe fehlt' }
if ((Invoke-Mach 'paket' @('package') (Get-Date).AddMinutes(30)) -ne 'fertig') { throw 'package zu langsam' }
'fertig=ja' | Out-File -Append -Encoding utf8 $env:GITHUB_OUTPUT
