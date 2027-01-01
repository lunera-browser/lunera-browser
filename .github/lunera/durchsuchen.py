"""durchsuchen.py <app-ordner>...: sucht vor dem Veroeffentlichen nach Schluesseln, Zugangsdaten, Protokollen und persoenlichen Pfaden, auch in omni.ja. Ende 1 bei einem Fund."""
import hashlib, io, os, re, sys, zipfile
REGELN = {
    "private Ausgabe eingeschaltet": rb"lunera\.private\.\w+[\"']?\s*[,:=]\s*[\"']?true",
    "private Serveradresse": rb"lunera\.private\.homeServer[\"']?\s*[,:=]\s*[\"']?http|https?://\d+\.\d+\.\d+\.\d+:8765",
    "private Ausgabe": rb"(?m)^\s*id\s*=\s*lunera-privat|DistributionID[^\n]{0,20}lunera-privat",
    "privater Schluessel": rb"-----BEGIN [A-Z ]*PRIVATE KEY-----\s*(?:\\n)?[A-Za-z0-9+/=]{40}",
    "Zugangsschluessel": rb"(?<![A-Za-z0-9_])(?:gh[pousr]_[A-Za-z0-9]{36}|github[_]pat_[A-Za-z0-9_]{50}|AKIA[0-9A-Z]{16}(?![0-9A-Za-z])|sk-[A-Za-z0-9_-]{40}|xox[bp]-[0-9A-Za-z-]{20})",
    "Zugangsdaten in Adresse": rb"https?://[A-Za-z0-9._-]{2,40}:[A-Za-z0-9._%-]{8,80}@[a-z0-9-]+\.[a-z]",
    "persoenlicher Pfad": rb"(?:/Users/|/home/|[A-Z]:\\\\?Users\\\\?)(?!runner\b|\$|<|%|[Uu]ser(?:name)?\b)[A-Za-z][A-Za-z0-9._-]{2,30}[/\\]",
    "persoenliche Mailadresse": rb"(?<![\w.+-])[\w.+-]{2,40}@(?:proton(?:mail)?|gmail|gmx|web|icloud|outlook|hotmail)\.[a-z]{2,3}(?![\w-])",
}
NAMEN = re.compile(r"(?:\.log|\.pem|\.key|\.p12|\.pfx|\.env|\.sqlite|\.netrc|logins\.json|key4\.db|id_rsa.*|\.DS_Store)$", re.I)
# Geprueft am 24.12.2026: Beispiele und Listen von Mozilla und uBlock, als gekuerzte SHA-256
liste = os.path.join(os.path.dirname(os.path.abspath(__file__)), "bekannt.txt")
BEKANNT = set(open(liste).read().split()) if os.path.exists(liste) else set()
funde, zahl = {}, 0
kurz = lambda art, was: hashlib.sha256((art + was).encode()).hexdigest()[:16]

def pruefe(name, d, tief=0):
    global zahl
    zahl += 1
    if NAMEN.search(name):
        funde.setdefault(("Dateiname", name.rsplit("/", 1)[-1]), name)
    for art, r in REGELN.items():
        for m in re.finditer(r, d):
            funde.setdefault((art, m.group()[:90].decode("latin-1")), name)
    if tief < 2 and name.endswith((".ja", ".xpi", ".zip", ".jar")):
        z = zipfile.ZipFile(io.BytesIO(d))
        for i in z.infolist():
            if not i.is_dir():
                pruefe(name + "!" + i.filename, z.read(i), tief + 1)

for w in sys.argv[1:]:
    for o, _, fs in os.walk(w):
        for f in fs:
            p = os.path.join(o, f)
            if not os.path.islink(p):
                pruefe(p.replace("\\", "/"), open(p, "rb").read())
if os.environ.get("NEU_BEKANNT"):
    print("\n".join(sorted(kurz(*k) for k in funde)))
    sys.exit()
funde = {k: v for k, v in funde.items() if kurz(*k) not in BEKANNT}
print("%d Dateien durchsucht, %d Funde" % (zahl, len(funde)))
for (art, was), wo in sorted(funde.items()):
    print("FUND %s: %r in %s" % (art, was, wo))
sys.exit(1 if funde or zahl < 1000 else 0)
