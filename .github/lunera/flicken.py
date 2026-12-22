"""flicken.py <omni.ja> <Quellbaum>: tauscht die Lunera-Dateien in einer fertigen App gegen die aus dem Quellbaum (nur zum Testen)."""
import os, struct, sys, zipfile, zlib

ja, src = sys.argv[1], sys.argv[2]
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
pairs.append((os.path.join(base, "lunera-l10n/process.js"), C + "lunera-l10n/process.js"))
skin = os.path.join(src, "browser/themes/shared/lumen")
for f in os.listdir(skin):
    if f.endswith(".css"):
        pairs.append((os.path.join(skin, f), "chrome/browser/skin/classic/browser/" + f))
for f in os.listdir(os.path.join(skin, "icons")):
    pairs.append((os.path.join(skin, "icons", f), "chrome/browser/skin/classic/browser/lumen/icons/" + f))
for p, to in (("browser/base/content/browser-siteIdentity.js", "browser-siteIdentity.js"), ("browser/base/content/browser-trustPanel.js", "browser-trustPanel.js"),
              ("browser/components/tabbrowser/content/tabs.js", "tabbrowser/tabs.js")):
    if os.path.exists(os.path.join(src, p)):
        pairs.append((os.path.join(src, p), C + to))
assert "modules/SharingUtils.sys.mjs" in files and "modules/BrowserGlue.sys.mjs" in files
new = changed = 0
for p, name in pairs:
    data = open(p, "rb").read()
    new += name not in files
    changed += name in files and files[name] != data
    files[name] = data
with zipfile.ZipFile(ja, "w", zipfile.ZIP_STORED) as z:
    for name, data in files.items():
        z.writestr(zipfile.ZipInfo(name, (2010, 1, 1, 0, 0, 0)), data)
print("%d Dateien, davon %d ersetzt, %d neu" % (len(files), changed, new))
