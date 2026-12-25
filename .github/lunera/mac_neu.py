#!/usr/bin/env python3
"""Mac: Helligkeit und Nachtmodus (auch Vollbild und Menues), Sternenhimmel, angeheftete Erweiterungen,
Tresor ueber den Schluesselbund nach Neustart und nach geaenderter Signatur. Nach mac_tasten.py starten (Helfer)."""
import argparse, os, secrets, shutil, subprocess, time
from screenshots import Shooter

p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
a = p.parse_args(); a.lang, a.scheme = "en", "light"
HELFER = os.path.join(os.path.dirname(os.path.abspath(a.work)), "helfer")
APP = a.bin.split("/Contents/")[0]
fehler = []


def ok(name, v, info=""):
    if not v:
        fehler.append(name)
    print("OK    " if v else "FEHLER", name, info, flush=True)


def teil(name, f):
    try:
        f()
    except Exception as e:
        ok(name, False, str(e)[:300])


def bild(n):
    subprocess.run(["screencapture", "-x", os.path.join(s.out, n + ".png")], timeout=30)


def osa(t):
    try:
        r = subprocess.run(["osascript", "-e", t], capture_output=True, text=True, timeout=30)
        return (r.stdout + r.stderr).strip()
    except subprocess.TimeoutExpired:
        return "Zeitgrenze"


def taste(code, mods=""):
    osa('tell application "System Events" to key code %d%s' % (code, " using {%s}" % mods if mods else "")); time.sleep(1)


def klick(xy, mod="ohne"):
    subprocess.run([HELFER, "klick", mod, str(xy[0]), str(xy[1])], timeout=20); time.sleep(1.5)


def licht(b, night):
    s.m.run("Services.prefs.setIntPref('lunera.light.brightness', args[0]); Services.prefs.setStringPref('lunera.light.night', args[1]); await sleep(700); return 1;", b, night)


EBENE = """const w = W(), e = w.document.getElementById("lunera-light-layer"); if (!e) return null; const r = e.getBoundingClientRect();
  return { offen: e.matches(":popover-open"), deckt: r.width >= w.innerWidth && r.height >= w.innerHeight, vollbild: w.fullScreen };"""
MITTE = """const w = W(), e = w.document.querySelector(args[0]); if (!e) return null; const r = e.getBoundingClientRect();
  return r.width ? [w.mozInnerScreenX + r.x + r.width / 2, w.mozInnerScreenY + r.y + r.height / 2, r.x, r.right] : null;"""


def helligkeit():
    bild("licht-aus")
    for n, b, night in (("dunkel-60", 60, "off"), ("nacht", 100, "on"), ("nacht-60", 60, "on")):
        licht(b, night); r = s.m.run(EBENE); ok("Ebene " + n, r and r["offen"] and r["deckt"], r); bild("licht-" + n)
    s.front(); s.m.run("W().document.getElementById('PanelUI-menu-button').click(); await sleep(1500); return 1;"); bild("licht-menue"); taste(53)
    v = s.m.run("const w = W(); return [w.screenX + w.outerWidth * .6, w.screenY + w.outerHeight * .6];")
    klick(v, "ctrl"); bild("licht-kontextmenue"); taste(53)
    s.front(); taste(3, "command down, control down"); time.sleep(4)
    r = s.m.run(EBENE); ok("Ebene im Vollbild", r and r["offen"] and r["deckt"] and r["vollbild"], r); bild("licht-vollbild")
    s.m.run("W().document.getElementById('PanelUI-menu-button').click(); await sleep(1500); return 1;"); bild("licht-vollbild-menue"); taste(53)
    taste(3, "command down, control down"); time.sleep(4)
    r = s.m.run(EBENE); ok("Ebene nach dem Vollbild", r and r["offen"] and r["deckt"] and not r["vollbild"], r)
    licht(100, "off"); ok("Ebene wieder weg", s.m.run(EBENE) is None)


def himmel():
    s.m.run("const w = W(); const t = w.gBrowser.addTrustedTab(w.BROWSER_NEW_TAB_URL); w.gBrowser.selectedTab = t; await loaded(t, 2500); return 1;")
    s.m.run("Services.prefs.setStringPref('lumen.design.backdrop', 'sterne'); await sleep(1500); return 1;")
    ok("Himmel aktiv", s.m.run("return W().document.documentElement.hasAttribute('lunera-sky');")); bild("himmel-hell")
    osa('tell application "System Events" to tell appearance preferences to set dark mode to true'); time.sleep(3); bild("himmel-dunkel")
    osa('tell application "System Events" to tell appearance preferences to set dark mode to false'); time.sleep(2)
    s.m.run("Services.prefs.clearUserPref('lumen.design.backdrop'); W().gBrowser.removeCurrentTab(); await sleep(800); return 1;")


MERKER = """const { PlacesUtils: P } = ChromeUtils.importESModule('resource://gre/modules/PlacesUtils.sys.mjs');
  const b = await P.bookmarks.fetch({ url: args[0] }); return b ? [b.title, b.parentGuid] : null;"""


def lesezeichen():
    """Befehl D mit echter Taste: Fenster geht auf, nach der Eingabetaste ist die Seite gespeichert."""
    url = s.m.run("const w = W(); const t = w.gBrowser.addTrustedTab('https://www.nutrition.gov/recipes/quick-and-easy-pizza'); w.gBrowser.selectedTab = t; await loaded(t, 3000); return w.gBrowser.currentURI.spec;")
    ok("Lesezeichen vorher nicht da", s.m.run(MERKER, url) is None, url)
    s.front(); taste(2, "command down"); time.sleep(2)
    r = s.m.run("return [...W().document.querySelectorAll('panel')].filter(p => p.state == 'open').map(p => p.id);")
    ok("Befehl D oeffnet das Fenster", "editBookmarkPanel" in r, r); bild("lesezeichen-fenster")
    taste(36); time.sleep(3)
    ok("Fenster nach der Eingabetaste zu", s.m.run("return W().document.getElementById('editBookmarkPanel')?.state != 'open';"))
    r = s.m.run(MERKER, url); ok("Befehl D: Lesezeichen gespeichert", r, r); bild("lesezeichen-danach")
    s.m.run("W().gBrowser.removeCurrentTab(); await sleep(800); return 1;")


TABS = """const w = W(), S = w.gLumenSpaces; return { space: S.current(), sichtbar: w.gBrowser.visibleTabs.filter(t => !t.closing).length,
  fremd: w.gBrowser.tabs.filter(t => !t.closing && S.tabSpace(t) == args[0]).map(t => t.linkedBrowser.currentURI.spec), seite: w.gBrowser.currentURI.spec };"""


def letzter_tab():
    """Befehl W mit echter Taste auf dem letzten Tab eines Space: das Fenster und die Tabs der anderen Spaces bleiben."""
    alt, neu = s.m.run("""const w = W(), S = w.gLumenSpaces, g = w.gBrowser; if (!S.list().length) S.create("Alltag"); await sleep(1200); const alt = S.current(), neu = S.create("Reise").id;
      S.switchTo(neu, { animate: false }); await sleep(800); const t = g.addTrustedTab("https://www.yr.no/en"); g.selectedTab = t; await loaded(t, 2500);
      for (const x of g.visibleTabs.filter(x => x != t)) g.removeTab(x, { animate: false }); await sleep(800); return [alt, neu];""")
    v = s.m.run(TABS, alt); ok("Befehl W: Ausgangslage", v["space"] == neu and v["sichtbar"] == 1 and v["fremd"], v)
    for n in ("Seite", "Startseite"):
        s.front(); taste(13, "command down"); time.sleep(3); bild("letzter-tab-" + n.lower())
        try:
            r = s.m.run(TABS, alt)
        except Exception as e:
            ok("Befehl W auf dem letzten Tab (%s): Fenster bleibt offen" % n, False, str(e)[:200]); s.stop(); neustart(); s.front(); return
        ok("Befehl W auf dem letzten Tab (%s): Fenster bleibt offen" % n, r["fremd"] == v["fremd"] and r["sichtbar"] >= 1 and (n != "Seite" or "yr.no" not in r["seite"]), r)
    s.m.run("const S = W().gLumenSpaces; S.switchTo(args[0], { animate: false }); await sleep(1000); return 1;", alt)
    r = s.m.run(TABS, alt); ok("Zurueck im ersten Space", r["space"] == alt and r["sichtbar"] >= len(v["fremd"]), r)


def erweiterungen():
    ID = "ublock0_raymondhill_net-browser-action"
    s.m.run("const { CustomizableUI: C } = ChromeUtils.importESModule('moz-src:///browser/components/customizableui/CustomizableUI.sys.mjs'); C.addWidgetToArea(args[0], 'nav-bar'); await sleep(1500); return 1;", ID)
    knoepfe = ["#" + ID, "#unified-extensions-button", "#lock_lumen_browser-browser-action", "#lumen-account-button", "#PanelUI-menu-button"]
    lage = [(k, s.m.run(MITTE, k)) for k in knoepfe]; bild("erweiterungen")
    da = sorted((x[1] for x in lage if x[1]), key=lambda m: m[2])
    ok("Knoepfe rechts in einer Reihe, nichts ueberlappt", len(da) >= 4 and all(l[3] <= r[2] + 1 for l, r in zip(da, da[1:])), lage)
    s.front(); klick(dict(lage)["#" + ID]); time.sleep(2)
    r = s.m.run("return [...W().document.querySelectorAll('panel')].filter(p => p.state == 'open').map(p => p.id);")
    ok("angeheftete Erweiterung laesst sich anklicken", r, r); bild("erweiterung-offen"); taste(53)


def neustart():
    keep, keep2 = shutil.rmtree, os.makedirs
    shutil.rmtree, os.makedirs = lambda *x, **k: None, lambda *x, **k: keep2(*x, **{**k, "exist_ok": True})
    try:
        s.start()
    finally:
        shutil.rmtree, os.makedirs = keep, keep2


KONTO = "const { LumenAccounts: A } = ChromeUtils.importESModule('chrome://browser/content/LumenAccounts.sys.mjs'); "
STAND = KONTO + "W().setTimeout(() => A.refresh(), 0); for (let i = 0; i < 20 && !(A.state().signedIn && !A.state().locked); i++) await sleep(500); return A.state();"


def tresor():
    s.m.run(KONTO + "await A.createLocalAccount({ username: 'demo-konto', password: args[0] }); await sleep(2000); return 1;", "Test-" + secrets.token_urlsafe(18))
    r = s.m.run(STAND); ok("Tresor angelegt und offen", r.get("signedIn") and not r.get("locked"), r)
    s.stop(); neustart(); s.front(); r = s.m.run(STAND); bild("tresor-neustart")
    ok("Tresor nach Neustart offen", r.get("signedIn") and not r.get("locked"), r)
    s.stop()
    # Update nachstellen: andere Ad-hoc-Signatur derselben Testkopie
    print(subprocess.run(["codesign", "--force", "--sign", "-", "--preserve-metadata=entitlements,flags", "--identifier", "lu.lunera.test", APP], capture_output=True, text=True).stderr.strip())
    neustart(); time.sleep(6); bild("tresor-andere-signatur")
    print("Fenster des Schluesselbunds:", osa('tell application "System Events" to get name of every process whose name is "SecurityAgent"'))
    osa('tell application "System Events" to key code 53'); time.sleep(3)
    print("Stand danach:", s.m.run(STAND)); bild("tresor-andere-signatur-danach")


s = Shooter(a)
try:
    s.start()
    s.m.cmd("WebDriver:SetWindowRect", {"x": 60, "y": 60, "width": 1280, "height": 820})
    s.m.run("const w = W(); const t = w.gBrowser.addTrustedTab('https://www.openstreetmap.org/#map=13/49.6110/6.1300'); w.gBrowser.selectedTab = t; await loaded(t, 3000); return 1;")
    s.front()
    for n, f in (("Lesezeichen", lesezeichen), ("Erweiterungen", erweiterungen), ("Himmel", himmel), ("Helligkeit", helligkeit), ("Letzter Tab eines Space", letzter_tab), ("Tresor", tresor)):
        teil(n, f)
finally:
    s.stop()
print("Fehler:", len(fehler), fehler)
