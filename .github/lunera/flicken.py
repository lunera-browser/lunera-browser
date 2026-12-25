"""flicken.py <omni.ja> <Quellbaum> [Liste]: tauscht die Lunera-Dateien in einer fertigen App gegen die aus dem Quellbaum. Mit Liste nur genau diese Quelldateien, jede muss schon in der App stecken."""
import os, re, struct, sys, zipfile, zlib

ja, src = sys.argv[1], sys.argv[2]
def lesen(ja):
    raw = open(ja, "rb").read()
    end = raw.rindex(b"PK\x05\x06")
    count, size, pos = struct.unpack("<HII", raw[end + 10:end + 20])
    files = {}
    for _ in range(count):
        meth, = struct.unpack("<H", raw[pos + 10:pos + 12])
        csize, usize, nl, xl, cl = struct.unpack("<IIHHH", raw[pos + 20:pos + 34])
        off, = struct.unpack("<I", raw[pos + 42:pos + 46])
        name = raw[pos + 46:pos + 46 + nl].decode()
        ln, lx = struct.unpack("<HH", raw[off + 26:off + 30])
        data = raw[off + 30 + ln + lx:off + 30 + ln + lx + csize]
        files[name] = zlib.decompress(data, -15) if meth == 8 else data
        assert len(files[name]) == usize, name
        pos += 46 + nl + xl + cl
    return files


def werte(alt, neu):
    """Standardwerte lumen.* und lunera.* aus der Quelle in die gepackte firefox.js. Alles andere bleibt, die Datei laeuft durch die Vorverarbeitung."""
    muster = re.compile(r'^pref\("((?:lumen|lunera)\.[^"]+)",.*$', re.M)
    q, z = {}, {}
    for d, t in ((q, neu), (z, alt)):
        for m in muster.finditer(t):
            d.setdefault(m[1], []).append(m[0].rstrip())
    weg = sorted(k for k in z if k not in q)
    zahl = sorted(k for k in z if k in q and len(q[k]) != len(z[k]) and set(q[k]) != set(z[k]))
    if weg or zahl or not z:
        sys.exit("Nichts geschrieben. Standardwerte passen nicht: weg %s, andere Zahl %s, in der App %d" % (weg, zahl, len(z)))
    gleich = {k: iter(q[k]) for k in z if len(q[k]) == len(z[k])}
    t = muster.sub(lambda m: next(gleich[m[1]]) if m[1] in gleich else m[0], alt)
    dazu = [l for k in q if k not in z for l in q[k]]
    print("Standardwerte geaendert:", [l for k in gleich for a, l in zip(z[k], q[k]) if a != l], "neu:", dazu)
    return t.rstrip("\n") + "\n" + "".join(l + "\n" for l in dazu)


def schreiben(ja, files):
    with zipfile.ZipFile(ja, "w", zipfile.ZIP_STORED) as z:
        for name, data in files.items():
            z.writestr(zipfile.ZipInfo(name, (2010, 1, 1, 0, 0, 0)), data)


files = lesen(ja)
C = "chrome/browser/content/browser/"
pairs = []
for tree, to in (("browser/themes/shared/lumen/altui", C + "lumen/altui/"), ("browser/extensions/lumen-lock/addon", "chrome/browser/builtin-addons/lumen-lock/")):
    for d, _, fs in os.walk(os.path.join(src, tree)):
        for f in fs:
            p = os.path.join(d, f)
            pairs.append((p, to + os.path.relpath(p, os.path.join(src, tree)).replace(os.sep, "/")))
base = os.path.join(src, "browser/base/content")
for f in os.listdir(base):
    if f in ("browser.js", "browser-init.js") or (f.lower().startswith(("lumen", "lunera")) and os.path.isfile(os.path.join(base, f))):
        pairs.append((os.path.join(base, f), C + f))
pairs.append((os.path.join(src, "browser/modules/SharingUtils.sys.mjs"), "modules/SharingUtils.sys.mjs"))
pairs.append((os.path.join(src, "browser/components/BrowserGlue.sys.mjs"), "modules/BrowserGlue.sys.mjs"))
# LuneraStrings erwartet jede Datei je Sprache, fehlt eine, waechst der Browser beim Start ohne Ende: immer alle mitnehmen
for d, _, fs in os.walk(os.path.join(base, "lunera-l10n")):
    pairs += [(os.path.join(d, f), C + os.path.relpath(os.path.join(d, f), base).replace(os.sep, "/")) for f in fs]
en = os.path.join(src, "browser/locales/en-US")
for d, _, fs in os.walk(en):
    for f in fs:
        n = "localization/en-US/" + os.path.relpath(os.path.join(d, f), en).replace(os.sep, "/")
        if n in files:
            pairs.append((os.path.join(d, f), n))
skin = os.path.join(src, "browser/themes/shared/lumen")
for f in os.listdir(skin):
    if f.endswith(".css"):
        pairs.append((os.path.join(skin, f), "chrome/browser/skin/classic/browser/" + f))
for f in os.listdir(os.path.join(skin, "icons")):
    pairs.append((os.path.join(skin, "icons", f), "chrome/browser/skin/classic/browser/lumen/icons/" + f))
for p, to in (("browser/base/content/browser-siteIdentity.js", "browser-siteIdentity.js"), ("browser/base/content/browser-trustPanel.js", "browser-trustPanel.js"),
              ("browser/components/tabbrowser/content/tabs.js", "tabbrowser/tabs.js"), ("browser/components/urlbar/content/UrlbarInput.mjs", "urlbar/UrlbarInput.mjs")):
    if os.path.exists(os.path.join(src, p)):
        pairs.append((os.path.join(src, p), C + to))
# Module aus moz-src liegen in der omni.ja eine Ebene hoeher
haupt = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(ja))), "omni.ja")
oben = {}
if len(sys.argv) > 3:
    nur = open(sys.argv[3], encoding="utf-8").read().split()
    MARKE, WERTE, PREFS = "browser/branding/lumen/", "browser/app/profile/firefox.js", "defaults/preferences/firefox.js"
    mn = open(os.path.join(src, MARKE + "content/jar.mn"), encoding="utf-8").read()
    for z, q in re.findall(r"^ +content/branding/(\S+)(?: +\((\S+)\))?", mn, re.M):
        pairs.append((os.path.normpath(os.path.join(src, MARKE + "content", q or z)), C[:-8] + "branding/" + z))
    # Bilder aus browser/base, z. B. logos/fxa-logo.svg
    for z, q in re.findall(r"^ +content/browser/(\S+\.(?:svg|png)) +\((content/[^*\s)]+)\)", open(os.path.join(src, "browser/base/jar.mn"), encoding="utf-8").read(), re.M):
        if C + z in files:
            pairs.append((os.path.join(src, "browser/base", q), C + z))
    # Zeichen und Bilder, die das Theme einzeln nennt, z. B. lumen-mark.svg
    for z, q in re.findall(r"^ +skin/classic/browser/(\S*[^/\s]) +\(\.\./shared/(lumen/[^*\s)]+)\)", open(os.path.join(src, "browser/themes/shared/jar.inc.mn"), encoding="utf-8").read(), re.M):
        pairs.append((os.path.join(src, "browser/themes/shared", q), "chrome/browser/skin/classic/browser/" + z))
    schon = {os.path.normcase(os.path.abspath(p)) for p, n in pairs}
    pairs += [(os.path.join(base, f), C + f) for f in os.listdir(base) if C + f in files and os.path.normcase(os.path.abspath(os.path.join(base, f))) not in schon]
    pairs = [(p, n) for p, n in pairs if os.path.relpath(p, src).replace(os.sep, "/") in nur]
    kern = lesen(haupt)
    ziel = lambda n: next((z for z in ("moz-src/" + n, n.replace("toolkit/components/extensions/", "chrome/toolkit/content/extensions/", 1), re.sub(r"^toolkit/components/extensions/([^/]+\.sys\.mjs)$", r"modules/\1", n)) if z in kern), None)
    oben = {n: open(os.path.join(src, n), "rb").read() for n in nur if ziel(n) and os.path.isfile(os.path.join(src, n))}
    da = set(oben) | {os.path.relpath(p, src).replace(os.sep, "/") for p, n in pairs if n in files}
    # Symbole fuer Finder, Dock und DMG setzt universal.sh ein, der Rest dieser Bilder gehoert nur zu Windows und Linux
    da |= {n for n in nur if n.startswith(MARKE) and n.rsplit(".", 1)[-1] in ("icns", "car", "ico", "bmp", "png", "jpg")}
    # Der Ordner altui wird als Ganzes gepackt, dort duerfen Dateien dazukommen
    da |= {n for n in nur if n.startswith("browser/themes/shared/lumen/altui/") and os.path.isfile(os.path.join(src, n))}
    if WERTE in nur and PREFS in files:
        da.add(WERTE)
    # Neue Lunera-Dateien aus browser/base duerfen dazukommen, wenn die Packliste sie nennt; fehlt danach eine genannte, wird nichts geschrieben
    if "browser/base/jar.mn" in nur:
        liste = dict((z, q) for z, q in re.findall(r"^ +content/browser/(\S+) +\(content/(\S+)\)", open(os.path.join(src, "browser/base/jar.mn"), encoding="utf-8").read(), re.M) if re.match("lumen|lunera", z, re.I) and not z.endswith("/"))
        neu = {"browser/base/content/" + q for z, q in liste.items() if z == q and C + z not in files}
        offen = sorted(z for z in liste if C + z not in files and C + z not in {n for p, n in pairs})
        if not liste or offen:
            sys.exit("Nichts geschrieben. In der Packliste, aber nicht da: %s" % offen)
        da |= {"browser/base/jar.mn"} | neu
    roh = [p for p, n in pairs if b"\n#ifdef" in open(p, "rb").read() or b"\n#include" in open(p, "rb").read()] + [n for n, b in oben.items() if b"\n#ifdef" in b or b"\n#include" in b]
    if not nur or set(nur) - da or roh:
        sys.exit("Nichts geschrieben. Nicht austauschbar: %s, mit Vorverarbeitung: %s" % (sorted(set(nur) - da), roh))
assert "modules/SharingUtils.sys.mjs" in files and "modules/BrowserGlue.sys.mjs" in files
if len(sys.argv) > 3 and WERTE in nur:
    files[PREFS] = werte(files[PREFS].decode(), open(os.path.join(src, WERTE), encoding="utf-8").read()).encode()
new = changed = 0
for p, name in pairs:
    data = open(p, "rb").read()
    new += name not in files
    changed += name in files and files[name] != data
    files[name] = data
t = files[C + "LuneraStrings.sys.mjs"].decode()
soll = ["props/" + f for f in re.findall(r'\["chrome://[^"]+\.properties",\s*"([^"]+\.properties)"\]', t)]
soll += re.findall(r'"([^"]+\.ftl)"', t[t.index("// PATHS-BEGIN"):t.index("// PATHS-END")])
sprachen = {n[len(C) + 12:].split("/")[0] for n in files if n.startswith(C + "lunera-l10n/") and n.count("/", len(C) + 12)}
fehlt = [l + "/" + f for l in sorted(sprachen) for f in soll if C + "lunera-l10n/" + l + "/" + f not in files]
if fehlt or len(sprachen) < 8 or not soll:
    sys.exit("Nichts geschrieben, Sprachdateien fehlen (%d Sprachen): %s" % (len(sprachen), fehlt[:6]))
schreiben(ja, files)
if oben:
    kern.update({ziel(n): b for n, b in oben.items()}); schreiben(haupt, kern); print("In der oberen omni.ja ersetzt:", *sorted(oben))
print("%d Dateien, davon %d ersetzt, %d neu" % (len(files), changed, new))
