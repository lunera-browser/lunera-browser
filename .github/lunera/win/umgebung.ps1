# Richtet den Leihrechner ein: Auslagerungsdatei, MozillaBuild, Rust, Pfade für alle weiteren Schritte
param([Parameter(Mandatory = $true)][ValidateSet('gen', 'pgo')][string]$Art)
$ErrorActionPreference = 'Stop'
if (-not $env:GITHUB_ACTIONS) { throw 'Nur für GitHub Actions' }

$quelle = $env:GITHUB_WORKSPACE.Replace('\', '/')
$arbeit = (Split-Path $env:GITHUB_WORKSPACE).Replace('\', '/') + '/arbeit'
$laufwerk = $env:GITHUB_WORKSPACE.Substring(0, 2)
New-Item -ItemType Directory -Force "$arbeit/logs", "$arbeit/profil", "$arbeit/mozbuild", "$arbeit/tmp", "$arbeit/daten" | Out-Null

Get-PSDrive -PSProvider FileSystem | ForEach-Object { '{0}: frei {1:n1} GB, belegt {2:n1} GB' -f $_.Name, ($_.Free / 1GB), ($_.Used / 1GB) } | Tee-Object "$arbeit/logs/system.txt"
$cs = Get-CimInstance Win32_ComputerSystem
'{0} Kerne, {1:n1} GB Speicher' -f $cs.NumberOfLogicalProcessors, ($cs.TotalPhysicalMemory / 1GB) | Tee-Object -Append "$arbeit/logs/system.txt"

# Mozillas Clang 21 kann nur mit den C++-Bibliotheken bis Visual Studio 2022 bauen
$vs = & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.ATL -property installationPath
$cpp = @(Get-ChildItem "$vs\VC\Tools\MSVC" -Directory | ForEach-Object Name)
$frei = (Get-PSDrive $laufwerk[0]).Free / 1GB
"::notice title=Rechner::Visual Studio $vs, C++ $($cpp -join ', '), $laufwerk frei $('{0:n1}' -f $frei) GB"
if (-not $cpp -or @($cpp | Where-Object { [version]$_ -ge [version]'14.50' })) { throw "C++-Werkzeuge passen nicht: $($cpp -join ', ')" }
if ($frei -lt 60) { throw 'Zu wenig Platz für den Bau' }

# LTO braucht mehr als 16 GB zusagbaren Speicher
Add-Type -TypeDefinition @'
using System;
using System.ComponentModel;
using System.Runtime.InteropServices;
public static class Auslagerung {
    [StructLayout(LayoutKind.Sequential, Pack = 1)] struct Recht { public int Anzahl; public long Luid; public int Attribut; }
    [StructLayout(LayoutKind.Sequential)] struct Text { public ushort Laenge; public ushort Maximal; public IntPtr Puffer; }
    [DllImport("advapi32.dll", SetLastError = true)] static extern bool OpenProcessToken(IntPtr p, int zugriff, out IntPtr token);
    [DllImport("kernel32.dll")] static extern IntPtr GetCurrentProcess();
    [DllImport("advapi32.dll", SetLastError = true, CharSet = CharSet.Unicode)] static extern bool LookupPrivilegeValue(string rechner, string name, out long luid);
    [DllImport("advapi32.dll", SetLastError = true)] static extern bool AdjustTokenPrivileges(IntPtr token, bool aus, ref Recht neu, int laenge, IntPtr alt, IntPtr alteLaenge);
    [DllImport("kernel32.dll", SetLastError = true, CharSet = CharSet.Unicode)] static extern uint QueryDosDevice(string name, System.Text.StringBuilder ziel, int max);
    [DllImport("ntdll.dll")] static extern int NtCreatePagingFile(ref Text pfad, ref long min, ref long max, int prioritaet);
    public static void Anlegen(string laufwerk, string datei, long min, long max) {
        IntPtr token; Recht r = new Recht { Anzahl = 1, Attribut = 2 };
        if (!OpenProcessToken(GetCurrentProcess(), 0x28, out token)) throw new Win32Exception();
        if (!LookupPrivilegeValue(null, "SeCreatePagefilePrivilege", out r.Luid)) throw new Win32Exception();
        if (!AdjustTokenPrivileges(token, false, ref r, 0, IntPtr.Zero, IntPtr.Zero) || Marshal.GetLastWin32Error() != 0) throw new Win32Exception();
        var geraet = new System.Text.StringBuilder(260);
        if (QueryDosDevice(laufwerk, geraet, 260) == 0) throw new Win32Exception();
        string pfad = geraet + "\\" + datei;
        IntPtr puffer = Marshal.StringToHGlobalUni(pfad);
        Text t = new Text { Laenge = (ushort)(pfad.Length * 2), Maximal = (ushort)(pfad.Length * 2 + 2), Puffer = puffer };
        int rc = NtCreatePagingFile(ref t, ref min, ref max, 0);
        Marshal.FreeHGlobal(puffer);
        if (rc != 0) throw new Exception("NtCreatePagingFile 0x" + rc.ToString("X8"));
    }
}
'@
try { [Auslagerung]::Anlegen($laufwerk, 'lunera-pagefile.sys', 12GB, 24GB); 'Auslagerungsdatei angelegt' }
catch { "::warning::Auslagerungsdatei: $($_.Exception.Message)" }
'{0:n1} GB zusagbar' -f ((Get-CimInstance Win32_OperatingSystem).FreeVirtualMemory / 1MB) | Tee-Object -Append "$arbeit/logs/system.txt"

$setup = "$arbeit/MozillaBuildSetup.exe"
curl.exe -sSfL --retry 5 -o $setup https://ftp.mozilla.org/pub/mozilla/libraries/win32/MozillaBuildSetup-4.2.1.exe
if ($LASTEXITCODE) { throw 'MozillaBuild nicht geladen' }
if ((Get-FileHash $setup).Hash -ne '8EF5B3D2087E4867DC75BF19F5E62F12E917F518239415723CC70896B6F1E3D8') { throw 'MozillaBuild: Prüfsumme falsch' }
$sig = Get-AuthenticodeSignature $setup
if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'O=Mozilla Corporation') { throw "MozillaBuild: Signatur $($sig.Status)" }
"MozillaBuild SHA-256 $((Get-FileHash $setup).Hash)" | Tee-Object -Append "$arbeit/logs/system.txt"
Start-Process $setup -ArgumentList '/S' -Wait
if (-not (Test-Path C:\mozilla-build\VERSION)) { throw 'MozillaBuild fehlt' }
Remove-Item $setup

rustup toolchain install 1.92.0 --profile minimal --component rustfmt
if ($LASTEXITCODE) { throw 'Rust nicht installiert' }
$rust = (rustc +1.92.0 --print sysroot).Replace('\', '/') + '/bin'

@{
  LUNERA_ART = $Art; LUNERA_ARBEIT = $arbeit; LUNERA_OBJ = "$arbeit/obj-$Art"
  MOZCONFIG = "$quelle/.github/lunera/win/mozconfig"; MOZBUILD_STATE_PATH = "$arbeit/mozbuild"; MOZILLABUILD = 'C:\mozilla-build'
  RUSTC = "$rust/rustc.exe"; CARGO = "$rust/cargo.exe"; RUSTDOC = "$rust/rustdoc.exe"; RUSTUP_TOOLCHAIN = '1.92.0'
  MOZ_BUILD_DATE = (git log -1 --format=%cd --date=format:%Y%m%d%H%M%S); MOZ_NOSPAM = '1'
  TEMP = "$arbeit/tmp".Replace('/', '\'); TMP = "$arbeit/tmp".Replace('/', '\')
}.GetEnumerator() | ForEach-Object { "$($_.Key)=$($_.Value)" } | Out-File -Append -Encoding utf8 $env:GITHUB_ENV
