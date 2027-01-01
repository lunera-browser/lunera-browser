#!/usr/bin/env python3
"""Mac: Import aus Safari und Chrome (Test-Lesezeichen), Standardbrowser und Kuerzel mit echten Tasten"""
import argparse, json, os, plistlib, subprocess, time
from screenshots import Shooter

p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
a = p.parse_args(); a.lang, a.scheme = "en", "light"
L = os.path.expanduser("~/Library")
fehler = 0


def ok(name, v, info=""):
    global fehler
    fehler += not v
    print("OK    " if v else "FEHLER", name, info, flush=True)


def osa(t):
    try:
        r = subprocess.run(["osascript", "-e", t], capture_output=True, text=True, timeout=40)
        return (r.stdout + r.stderr).strip()
    except subprocess.TimeoutExpired:
        return "Zeitgrenze"


def bild(n):
    subprocess.run(["screencapture", "-x", s.out + "/" + n + ".png"])


def daten():
    try:
        os.makedirs(L + "/Safari", exist_ok=True)
        with open(L + "/Safari/Bookmarks.plist", "wb") as f:
            plistlib.dump({"WebBookmarkType": "WebBookmarkTypeList", "Children": [{"WebBookmarkType": "WebBookmarkTypeList", "Title": "BookmarksBar", "Children": [
                {"WebBookmarkType": "WebBookmarkTypeLeaf", "URLString": "https://www.openstreetmap.org/", "URIDictionary": {"title": "OpenStreetMap"}}]}]}, f, fmt=plistlib.FMT_BINARY)
    except OSError as e:
        print("Safari-Daten nicht anlegbar:", e)
    c = L + "/Application Support/Google/Chrome"
    os.makedirs(c + "/Default", exist_ok=True)
    leer = {"type": "folder", "name": "Other", "children": []}
    json.dump({"profile": {"info_cache": {"Default": {"name": "Person 1"}}, "last_used": "Default"}}, open(c + "/Local State", "w"))
    json.dump({"roots": {"bookmark_bar": {"type": "folder", "name": "Bookmarks bar", "children": [{"type": "url", "name": "Yr", "url": "https://www.yr.no/en"}]},
                         "other": leer, "synced": leer}, "version": 1}, open(c + "/Default/Bookmarks", "w"))


RUF = "const d = settingsDoc(); const f = d.defaultView.__filmMock; "
daten()
s = Shooter(a)
try:
    s.start()
    s.m.run("""const w = W(); w.gBrowser.selectedTab = w.gBrowser.addTrustedTab("chrome://browser/content/lumen/altui/settings.html");
      for (let i = 0; i < 80 && !settingsDoc()?.querySelector(".set-sec"); i++) await sleep(150); await sleep(1500); return 1;""")
    q = s.m.run(RUF + "return (await f('import-sources')).map(x => ({ id: x.id, name: x.name, icon: !!x.icon }));")
    print(q)
    for key, url in (("chrome", "https://www.yr.no/en"), ("safari", "https://www.openstreetmap.org/")):
        hit = next((x for x in q if x["id"].split("|")[0] == key), None)
        ok("Quelle " + key, hit, hit)
        if not hit:
            continue
        frei = s.m.run("const m = await ChromeUtils.importESModule('resource:///modules/MigrationUtils.sys.mjs').MigrationUtils.getMigrator(args[0]); return await m.hasPermissions();", key)
        print("Zugriff ohne Nachfrage:", frei)
        if frei:
            r = s.m.run(RUF + "return await f('import-all', { src: args[0] });", hit["id"])
            n = s.m.run("const { PlacesUtils } = ChromeUtils.importESModule('resource://gre/modules/PlacesUtils.sys.mjs'); return !!(await PlacesUtils.bookmarks.fetch({ url: args[0] }));", url)
            ok("Import " + key, n, r)
        else:
            s.m.run(RUF + "f('import-all', { src: args[0] }); return 1;", hit["id"])
            time.sleep(4); bild("import-%s-hinweis" % key)
            osa('tell application "System Events" to key code 36'); time.sleep(4); bild("import-%s-ordner" % key)
            osa('tell application "System Events" to key code 53'); time.sleep(2)
    s.front()
    s.m.run("const b = settingsDoc().querySelector('.def-ctl button'); b.scrollIntoView(); b.click(); return 1;")
    time.sleep(6); bild("standardbrowser")
    print(osa('tell application "System Events" to tell process "CoreServicesUIAgent" to get name of buttons of window 1'))
    # Die Rueckfrage von macOS beantwortet nur ein Mensch, darum endet die Pruefung hier
    print("NICHT GEPRUEFT Standardbrowser: Rueckfrage von macOS bleibt unbeantwortet"); subprocess.run(["pkill", "-x", "CoreServicesUIAgent"]); time.sleep(2)
    s.front()

    def taste(t, mods):
        osa('tell application "System Events" to keystroke "%s" using {%s}' % (t, ", ".join(m + " down" for m in mods))); time.sleep(2)

    TABS = "return W().gBrowser.tabs.length;"
    FENSTER = "return [...Services.wm.getEnumerator('navigator:browser')].length;"
    SPOT = "return W().document.documentElement.hasAttribute('lunera-spotlight');"
    LEISTE = "return W().document.documentElement.cloneNode(false).outerHTML + W().document.getElementById('sidebar-main')?.getBoundingClientRect().width;"
    n = s.m.run(TABS); taste("t", ["command"]); ok("Cmd T", s.m.run(TABS) == n + 1)
    taste("w", ["command"]); ok("Cmd W", s.m.run(TABS) == n)
    taste("l", ["command"]); ok("Cmd L", s.m.run("return W().gURLBar.focused;"))
    v = s.m.run(LEISTE); taste("b", ["command"]); ok("Cmd B", s.m.run(LEISTE) != v); taste("b", ["command"])
    taste("k", ["command", "shift"]); ok("Cmd Shift K oeffnet das Suchfeld", s.m.run(SPOT)); bild("suchfeld")
    taste("k", ["command", "shift"]); ok("Cmd Shift K schliesst es", not s.m.run(SPOT))
    f = s.m.run(FENSTER); taste("p", ["command", "shift"]); time.sleep(3)
    ok("Cmd Shift P", s.m.run("const { PrivateBrowsingUtils: P } = ChromeUtils.importESModule('resource://gre/modules/PrivateBrowsingUtils.sys.mjs'); return P.isWindowPrivate(W());") and s.m.run(FENSTER) == f + 1)
    taste("w", ["command", "shift"]); ok("Cmd Shift W", s.m.run(FENSTER) == f)
    taste("q", ["command"]); time.sleep(8); ok("Cmd Q beendet", s.proc.poll() is not None)
finally:
    s.stop()
print("Fehler:", fehler)
