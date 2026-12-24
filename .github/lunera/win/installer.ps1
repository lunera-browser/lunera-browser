# Baut aus dem fertigen Paket den unsignierten Installer und die Prüfsummen
$ErrorActionPreference = 'Stop'
$arbeit = $env:LUNERA_ARBEIT; $obj = $env:LUNERA_OBJ
$version = [regex]::Match((Get-Content -Raw browser/app/profile/firefox.js), '(?m)^pref\("lunera\.version", "([\d.]+)"\);').Groups[1].Value
if (-not $version) { throw 'lunera.version nicht gefunden' }
$zip = @(Get-ChildItem "$obj/dist/lumen-*.en-US.win64.zip")
if ($zip.Count -ne 1) { throw "$($zip.Count) Pakete gefunden" }
$aus = "$arbeit/ergebnis"
New-Item -ItemType Directory -Force $aus | Out-Null
Copy-Item "$arbeit/teile/7zSD.Win32.sfx" other-licenses/7zstub/lumen/7zSD.Win32.sfx -Force
& C:\mozilla-build\python3\python.exe mach --no-interactive repackage installer -o "$aus/Lunera-Setup-$version-unsigniert.exe" --package-name lumen --package $zip[0].FullName --tag browser/installer/windows/app.tag --setupexe "$obj/browser/installer/windows/instgen/setup.exe" --sfx-stub other-licenses/7zstub/lumen/7zSD.Win32.sfx
if ($LASTEXITCODE) { throw 'Installer nicht gebaut' }
Copy-Item $zip[0].FullName "$aus/Lunera-$version-win64-unsigniert.zip"
Copy-Item "$obj/browser/installer/windows/instgen/setup.exe" "$aus/setup.exe"

$tmp = "$arbeit/tmp/pruefung"
Expand-Archive "$aus/Lunera-$version-win64-unsigniert.zip" $tmp -Force
Get-ChildItem $tmp -Recurse -File -Include *.exe, *.dll | ForEach-Object {
  [pscustomobject]@{ Datei = $_.Name; Produkt = $_.VersionInfo.ProductName; Version = $_.VersionInfo.ProductVersion; Signatur = (Get-AuthenticodeSignature $_.FullName).Status }
} | Sort-Object Datei | Export-Csv -NoTypeInformation -Encoding utf8 "$aus/programmdateien.csv"
Get-ChildItem $aus -File | ForEach-Object { '{0}  {1}' -f (Get-FileHash $_.FullName).Hash.ToLower(), $_.Name } | Out-File -Encoding ascii "$arbeit/SHA256SUMS.txt"
"commit $env:GITHUB_SHA`nlauf $env:GITHUB_SERVER_URL/$env:GITHUB_REPOSITORY/actions/runs/$env:GITHUB_RUN_ID" | Out-File -Append -Encoding ascii "$arbeit/SHA256SUMS.txt"
Move-Item "$arbeit/SHA256SUMS.txt" $aus
'::notice title=Ergebnis::' + ((Get-ChildItem $aus -File | ForEach-Object { '{0} {1:n1} MB' -f $_.Name, ($_.Length / 1MB) }) -join ' | ')
Get-Content "$aus/SHA256SUMS.txt"
