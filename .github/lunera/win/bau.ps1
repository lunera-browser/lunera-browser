# Baut bis zur Zeitgrenze. Wird der Bau nicht fertig, sichert er den Zwischenstand für den nächsten Auftrag desselben Laufs.
param([Parameter(Mandatory = $true)][int]$Minuten, [switch]$NurEinrichten, [int]$Takt = 120)
$ErrorActionPreference = 'Stop'
$arbeit = $env:LUNERA_ARBEIT; $obj = $env:LUNERA_OBJ
$python = 'C:\mozilla-build\python3\python.exe'
$ende = (Get-Date).AddMinutes($Minuten)

function Invoke-Mach([string]$Name, [string[]]$Befehl, [datetime]$Bis) {
  $log = "$arbeit/logs/$Name.txt"
  $p = Start-Process $python -ArgumentList (@('mach', '--no-interactive') + $Befehl) -NoNewWindow -PassThru -RedirectStandardOutput $log -RedirectStandardError "$log.fehler"
  $null = $p.Handle
  while (-not $p.WaitForExit($Takt * 1000)) {
    '{0:HH:mm} {1}: frei {2:n1} GB, zusagbar {3:n1} GB | {4}' -f (Get-Date), $Name, ((Get-PSDrive $arbeit.Substring(0, 1)).Free / 1GB), ((Get-CimInstance Win32_OperatingSystem).FreeVirtualMemory / 1MB), (Get-Content $log -Tail 1) | Out-Host
    if ((Get-Date) -gt $Bis) {
      taskkill /T /F /PID $p.Id | Out-Null
      $p.WaitForExit()
      return 'zeit'
    }
  }
  Get-Content $log -Tail 40 | Out-Host
  Get-Content "$log.fehler" -Tail 20 | Out-Host
  if ($p.ExitCode) { throw "$Name beendet mit $($p.ExitCode)" }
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

Copy-Item "$arbeit/teile/Lunera Vault.exe" "$obj/dist/bin/Lunera Vault.exe"
if ((Invoke-Mach 'paket' @('package') (Get-Date).AddMinutes(30)) -ne 'fertig') { throw 'package zu langsam' }
'fertig=ja' | Out-File -Append -Encoding utf8 $env:GITHUB_OUTPUT
