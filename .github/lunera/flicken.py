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
    pairs = [(p, n) for p, n in pairs if os.path.relpath(p, src).replace(os.sep, "/") in nur]
    kern = lesen(haupt)
    ziel = lambda n: next((z for z in ("moz-src/" + n, n.replace("toolkit/components/extensions/", "chrome/toolkit/content/extensions/", 1)) if z in kern), None)
    oben = {n: open(os.path.join(src, n), "rb").read() for n in nur if ziel(n) and os.path.isfile(os.path.join(src, n))}
    da = set(oben) | {os.path.relpath(p, src).replace(os.sep, "/") for p, n in pairs if n in files}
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
