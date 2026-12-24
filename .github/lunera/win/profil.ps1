# Lässt den Messbau die Übungsseiten durchlaufen und schreibt daraus das PGO-Profil
$ErrorActionPreference = 'Stop'
$arbeit = $env:LUNERA_ARBEIT; $obj = $env:LUNERA_OBJ
$env:LLVM_PROFDATA = (Get-ChildItem "$env:MOZBUILD_STATE_PATH/clang/bin/llvm-profdata.exe").FullName
$env:JARLOG_FILE = "$arbeit/profil/en-US.log"
$env:LUMEN_DATA_ROOT = "$arbeit/daten"
Push-Location $obj
try {
  & C:\mozilla-build\python3\python.exe "$env:GITHUB_WORKSPACE/mach" python "$env:GITHUB_WORKSPACE/build/pgo/profileserver.py" 2>&1 | Out-File -Encoding utf8 "$arbeit/logs/profil.txt"
  if ($LASTEXITCODE) { Get-Content "$arbeit/logs/profil.txt" -Tail 60; throw "Profillauf beendet mit $LASTEXITCODE" }
} finally { Pop-Location }
Move-Item "$obj/merged.profdata" "$arbeit/profil/merged.profdata"
Get-ChildItem "$arbeit/profil" | Format-Table Name, Length
foreach ($f in 'merged.profdata', 'en-US.log') { if ((Get-Item "$arbeit/profil/$f").Length -lt 100KB) { throw "$f ist zu klein" } }
