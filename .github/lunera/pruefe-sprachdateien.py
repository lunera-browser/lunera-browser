"""Prueft in fertigen Paketen, ob jede Sprache alle .properties hat, auf die LuneraStrings umleitet. Fehlt eine, waechst der Browser beim Start ohne Ende.
Aufruf: python -I build/pruefe-sprachdateien.py <browser/omni.ja> [...]"""
import re, struct, sys, zlib

def lies(ja):
    raw = open(ja, "rb").read()
    end = raw.rindex(b"PK\5\6")
    n, _, pos = struct.unpack("<HII", raw[end + 10:end + 20])
    out = {}
    for _ in range(n):
        meth, = struct.unpack("<H", raw[pos + 10:pos + 12])
        cs, _, nl, xl, cl = struct.unpack("<IIHHH", raw[pos + 20:pos + 34])
        off, = struct.unpack("<I", raw[pos + 42:pos + 46])
        name = raw[pos + 46:pos + 46 + nl].decode()
        ln, lx = struct.unpack("<HH", raw[off + 26:off + 30])
        d = raw[off + 30 + ln + lx:off + 30 + ln + lx + cs]
        out[name] = zlib.decompress(d, -15) if meth == 8 else d
        pos += 46 + nl + xl + cl
    return out

schlecht = 0
for ja in sys.argv[1:]:
    f = lies(ja)
    s = f["chrome/browser/content/browser/LuneraStrings.sys.mjs"].decode()
    dateien = re.findall(r'\["chrome://[^"]+\.properties",\s*"([^"]+\.properties)"\]', s)
    wurzel = "chrome/browser/content/browser/lunera-l10n/"
    sprachen = sorted({n[len(wurzel):].split("/")[0] for n in f if n.startswith(wurzel) and "/" in n[len(wurzel):]})
    fehlt = [f"{l}/props/{d}" for l in sprachen for d in dateien if f"{wurzel}{l}/props/{d}" not in f]
    ok = bool(dateien and len(sprachen) >= 8 and not fehlt)
    schlecht += not ok
    print("ok    " if ok else "FEHLER", ja, len(sprachen), "Sprachen,", len(dateien), "Dateien je Sprache", fehlt[:4])
sys.exit(bool(schlecht))
