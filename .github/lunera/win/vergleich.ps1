# Vergleicht den Installer aus diesem Lauf mit dem veröffentlichten und startet den Browser daraus
param([string]$Neu = 'neu', [string]$Aus = 'vergleich', [string]$SiebenZip = '7z', [string]$Python = 'python', [string]$Alt = '')
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force $Aus | Out-Null
$url, $summe = Get-Content "$PSScriptRoot/vergleich.txt"
if (-not $Alt) {
  $Alt = "$Aus/alt.exe"
  curl.exe -sSfL --retry 5 -o $Alt $url
  if ($LASTEXITCODE) { throw 'Veröffentlichter Installer nicht geladen' }
}
if ((Get-FileHash $Alt).Hash -ne $summe) { throw 'Veröffentlichter Installer: Prüfsumme falsch' }
$setup = @(Get-ChildItem "$Neu/Lunera-Setup-*.exe")
if ($setup.Count -ne 1) { throw 'Installer aus dem Lauf nicht gefunden' }
foreach ($p in @($Alt, 'alt'), @($setup[0].FullName, 'neu')) {
  & $SiebenZip x -y "-o$Aus/$($p[1])" $p[0] | Out-Null
  if ($LASTEXITCODE) { throw "$($p[1]) nicht entpackt" }
}
& $Python "$PSScriptRoot/vergleich.py" "$Aus/alt" "$Aus/neu" "$Aus/bericht.txt"
$rc = $LASTEXITCODE
Get-ChildItem $Aus -Directory | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$Aus/alt.exe" -ErrorAction SilentlyContinue
if ($rc) { throw 'Vergleich nicht bestanden' }
