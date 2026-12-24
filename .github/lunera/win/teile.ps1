# Baut Lunera Vault und das selbstentpackende Startprogramm des Installers aus dem Quelltext
param([Parameter(Mandatory = $true)][string]$Ziel)
$ErrorActionPreference = 'Stop'
$quelle = (Resolve-Path "$PSScriptRoot/../../..").Path
New-Item -ItemType Directory -Force $Ziel | Out-Null

if (Test-Path "$quelle/lunera/vault/build.ps1") {
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$quelle/lunera/vault/build.ps1"
  if ($LASTEXITCODE) { throw 'Vault nicht gebaut' }
  Copy-Item "$quelle/lunera/vault/dist/Lunera Vault.exe" $Ziel
} elseif ((Get-Content "$PSScriptRoot/auftrag.txt") -contains 'modus=probe') { '::notice::Probe ohne Vault' }
else { throw 'Vault-Quellcode fehlt' }

$vs = & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
if (-not $vs) { throw 'Visual Studio nicht gefunden' }
$satz = Get-ChildItem "$vs\MSBuild\Microsoft\VC\*\Platforms\Win32\PlatformToolsets\*" -Directory | Where-Object Name -match '^v\d+$' | Sort-Object Name | Select-Object -Last 1 -ExpandProperty Name
if (-not $satz) { throw 'Werkzeugsatz nicht gefunden' }
"Werkzeugsatz $satz"
$sfx = "$quelle\other-licenses\7zstub\lumen"
$aus = Join-Path $sfx 'Win32\ReleaseD\7zSD.Win32.sfx'
if (Test-Path $aus) { Remove-Item $aus }
# Neuere Compiler warnen im alten 7-Zip-Quelltext, das Projekt würde daran abbrechen
$env:_CL_ = '/WX-'
& "$vs\MSBuild\Current\Bin\MSBuild.exe" "$sfx\SFXSetup.vcxproj" /nologo /v:minimal /t:Rebuild /p:Configuration=ReleaseD /p:Platform=Win32 "/p:PlatformToolset=$satz" "/p:SolutionDir=$sfx\"
if ($LASTEXITCODE) { throw 'Startprogramm des Installers nicht gebaut' }
Copy-Item $aus $Ziel
Get-ChildItem $Ziel | Format-Table Name, Length
