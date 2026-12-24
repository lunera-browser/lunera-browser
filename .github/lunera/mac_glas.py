#!/usr/bin/env python3
"""macOS 26: Glas in Menues und im Sichern-Dialog ueber einer farbigen Seite, hell und dunkel, dazu mit "Transparenz reduzieren".
Nimmt nur Bilder und Fensterlagen auf (lage.json); gemessen wird danach mit glas_messen.py."""
import argparse, json, os, re, subprocess, sys, time
from urllib.parse import quote
from screenshots import Shooter

MAC = sys.platform == "darwin"
p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
a = p.parse_args(); a.lang, a.scheme = "en", "light"
lage, fehler = {}, []
SEITE = "data:text/html;charset=utf-8," + quote("""<!doctype html><title>Farbfelder</title><style>html{height:100%;
background:repeating-linear-gradient(90deg,#0a4bff 0 150px,#ff7a00 150px 300px,#00a550 300px 450px,#e6007e 450px 600px)}</style>""")
VERGLEICH = r"""
import AppKit
let v = CommandLine.arguments.dropFirst().map { Double($0)! }
let app = NSApplication.shared; app.setActivationPolicy(.accessory)
let h = NSScreen.main!.frame.height
let w = NSWindow(contentRect: NSRect(x: v[0], y: h - v[1] - 300, width: 300, height: 300), styleMask: .borderless, backing: .buffered, defer: false)
w.isOpaque = false; w.backgroundColor = .clear; w.level = .popUpMenu
if #available(macOS 26.0, *) {
  let g = NSGlassEffectView(frame: NSRect(x: 0, y: 0, width: 300, height: 300)); g.cornerRadius = 12
  let t = NSTextField(labelWithString: "NSGlassEffectView"); t.frame = NSRect(x: 0, y: 0, width: 300, height: 30); g.contentView = t
  w.contentView = g; print("Glas")
} else { print("kein Glas vor macOS 26") }
fflush(stdout)
w.orderFrontRegardless()
DispatchQueue.main.asyncAfter(deadline: .now() + 9) { exit(0) }
app.run()
"""


def ok(name, v, info=""):
    if not v:
        fehler.append(name)
    print("OK    " if v else "FEHLER", name, info, flush=True)


def lauf(*x, t=40):
    try:
        r = subprocess.run(x, capture_output=True, text=True, timeout=t)
        return (r.stdout + r.stderr).strip()
    except (subprocess.TimeoutExpired, OSError) as e:
        return "nicht ausgefuehrt: %s" % e


def osa(t):
    return lauf("osascript", "-e", t)


def reduziert():
    """Was macOS den Programmen meldet, nicht nur der gespeicherte Wert"""
    return lauf("osascript", "-l", "JavaScript", "-e", 'ObjC.import("AppKit"); $.NSWorkspace.sharedWorkspace.accessibilityDisplayShouldReduceTransparency')


def bauen(name, quelle):
    ziel = os.path.join(os.path.dirname(s.work), name)
    if MAC and not os.path.exists(ziel):
        open(ziel + ".swift", "w").write(quelle)
        r = lauf("swiftc", "-O", ziel + ".swift", "-o", ziel, t=180)
        ok(name + " gebaut", os.path.exists(ziel), r[-300:])
    return ziel


def taste(code, mods=""):
    osa('tell application "System Events" to key code %d%s' % (code, " using {%s}" % mods if mods else "")); time.sleep(1)


def klick(xy, mod="ohne"):
    lauf(HELFER, "klick", mod, str(xy[0]), str(xy[1])); time.sleep(2)


def bild(name, fremd=None):
    """Ganzer Bildschirm und dazu die Lage aller Fenster von Lunera ausser dem Hauptfenster"""
    if fremd:
        w = [dict(zip(("x", "y", "w", "h"), fremd))]
    else:
        alle = s.windows(); w = [f for f in alle if f["w"] >= 100 and f["h"] >= 40 and f["id"] not in haupt]
    lauf("screencapture", "-x", os.path.join(s.out, name + ".png")); lage[name] = w
    if MAC:
        ok(name + ": Fenster da", w, w)


def dock(name):
    """Logo von Lunera im Dock neben den Programmen des Systems, Lunera laeuft dabei"""
    lauf("defaults", "write", "com.apple.dock", "autohide", "-bool", "false"); lauf("killall", "Dock"); time.sleep(8); s.front(); time.sleep(2)
    lauf("screencapture", "-x", os.path.join(s.out, name + ".png"))
    print("       Dock:", osa('tell application "System Events" to tell process "Dock" to get {name, position, size} of UI elements of list 1 whose name contains "Lunera"'))
    lauf("defaults", "write", "com.apple.dock", "autohide", "-bool", "true"); lauf("killall", "Dock"); time.sleep(4)


def farbseite():
    s.m.cmd("WebDriver:SetWindowRect", {"x": 0, "y": 30, "width": 1280, "height": 860})
    s.m.run("const w = W(), g = w.gBrowser; const t = g.addTrustedTab(args[0]); g.selectedTab = t; await loaded(t, 1500); return 1;", SEITE)


MITTE = """const w = W(), e = args[0] == "tab" ? w.gBrowser.selectedTab : w.gBrowser.selectedBrowser, r = e.getBoundingClientRect();
  return [w.mozInnerScreenX + r.x + r.width * args[1], w.mozInnerScreenY + r.y + r.height * args[2]];"""
APPMENUE = "W().document.getElementById('PanelUI-menu-button').click(); await sleep(1800); return W().document.getElementById('appMenu-popup').state;"
# glas.css ist derselbe Block wie in lumen-ruhe.css; so laesst er sich auch an einem Bau ohne ihn ansehen und messen
PROBE = """const d = W().document; d.getElementById("glas-probe")?.remove(); if (!args[0]) return false;
  const e = d.createElementNS("http://www.w3.org/1999/xhtml", "style"); e.id = "glas-probe"; e.textContent = args[0]; d.documentElement.append(e); await sleep(300);
  return e.sheet?.cssRules.length > 0;"""
FARBEN = """const w = W(), p = w.document.getElementById("appMenu-popup"), c = w.getComputedStyle(p.shadowRoot.querySelector("[part=content]")), aus = [];
  for (const e of p.querySelectorAll("*")) { const s = w.getComputedStyle(e); if (e.getBoundingClientRect().width > 250 && s.backgroundColor != "rgba(0, 0, 0, 0)") aus.push(e.id || e.className || e.localName, s.backgroundColor); }
  return { material: w.getComputedStyle(p).appearance, flaeche: c.backgroundColor, ecke: c.borderRadius, text: c.color, innen: aus,
    tastenkuerzel: w.getComputedStyle(p.querySelector(".subviewbutton[shortcut]"), "::after").color };"""


def durchlauf(vor):
    s.front(); xy = s.m.run(MITTE, "seite", .3, .25); klick(xy, "ctrl"); bild(vor + "rechtsklick-seite"); taste(53); taste(53)
    s.front(); xy = s.m.run(MITTE, "tab", .7, .5); klick(xy, "ctrl"); bild(vor + "rechtsklick-tab"); taste(53); taste(53)
    s.front(); r = osa('tell application "System Events" to tell (first process whose unix id is %d) to get {position, size} of menu bar item 8 of menu bar 1' % s.proc.pid)
    z = [int(x) for x in re.findall(r"-?\d+", r)]
    if len(z) == 4:
        klick((z[0] + z[2] / 2, z[1] + z[3] / 2)); bild(vor + "menueleiste"); taste(53); taste(53)
    elif MAC:
        ok(vor + "menueleiste", False, r)
    s.front(); r = s.m.run(APPMENUE); ok(vor + "appmenue offen", r == "open", r); print("      ", s.m.run(FARBEN)); bild(vor + "appmenue")
    s.m.run("W().document.getElementById('appMenu-popup').hidePopup(); await sleep(600); return 1;")
    # Mit "Transparenz reduzieren" muss dieselbe Regel deckend bleiben
    ok("Probe an", s.m.run(PROBE, GLAS)); r = s.m.run(APPMENUE); v = s.m.run(FARBEN); print("      ", v); ok(vor + "Probe: keine zweite Flaeche im Menue", not v["innen"], v["innen"]); bild(vor + "probe-appmenue-glas")
    s.m.run("W().document.getElementById('appMenu-popup').hidePopup(); await sleep(600); return 1;"); ok("Probe aus", not s.m.run(PROBE, ""))
    if MAC:
        s.front(); x, y = s.m.run(MITTE, "seite", .4, .2)
        q = subprocess.Popen([REF, str(x), str(y)], stdout=subprocess.PIPE, text=True); time.sleep(4)
        bild(vor + "vergleich-apple", (int(x), int(y), 300, 300)); print("       Vergleich:", q.communicate(timeout=20)[0].strip())
        if not vor.endswith("reduziert-"):
            dock(vor + "dock")
        # Zuletzt: der Dialog kann auf Leihrechnern haengen
        s.front(); taste(1, "command down"); time.sleep(5); bild(vor + "sichern")
        if not lage[vor + "sichern"]:
            # Beleg, woran es liegt: haengt der Hauptfaden in Apples Symboldienst, oder ging gar kein Dialog auf?
            t = lauf("/usr/bin/sample", str(s.proc.pid), "2", t=60)
            print("       Stapel:", {k: t.count(k) for k in ("ISIconManager", "NSSavePanel", "NSOpenPanel", "nsFilePicker", "mach_msg")})
        taste(53); time.sleep(2)


GLAS = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "glas.css"), encoding="utf-8").read()
s = Shooter(a); haupt = []
HELFER = bauen("helfer", re.search(r'HELFER = r"""(.*?)"""', open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "mac_tasten.py"), encoding="utf-8").read(), re.S).group(1))
REF = bauen("glasvergleich", VERGLEICH)
print("System:", lauf("sw_vers", "-productVersion"), lauf("uname", "-m"), "| Grafik:", re.findall(r"(?:Chipset Model|Metal Support|Metal Family): .*", lauf("system_profiler", "SPDisplaysDataType")))
vorher = reduziert(); print("Transparenz reduzieren am Anfang:", vorher)
for red in (False, True):
    if MAC:
        print(lauf("defaults", "write", "com.apple.universalaccess", "reduceTransparency", "-bool", "true" if red else "false")); time.sleep(3)
        ist = reduziert(); print("Transparenz reduzieren jetzt:", ist)
        if ist != ("true" if red else "false"):
            ok("Transparenz reduzieren = %s" % red, False, "liess sich auf diesem Rechner nicht einstellen, dieser Teil ist nicht geprueft")
            if red:
                break
    for schema in ("light", "dark"):
        a.scheme = schema; vor = ("hell-" if schema == "light" else "dunkel-") + ("reduziert-" if red else "")
        osa('tell application "System Events" to tell appearance preferences to set dark mode to %s' % ("true" if schema == "dark" else "false")); time.sleep(2)
        try:
            s.start(); farbseite(); haupt = [f["id"] for f in s.windows()]; durchlauf(vor)
        except Exception as e:
            ok(vor + "Durchlauf", False, str(e)[:300])
        finally:
            s.stop(); json.dump(lage, open(os.path.join(s.out, "lage.json"), "w"), indent=1)
if MAC:
    lauf("defaults", "write", "com.apple.universalaccess", "reduceTransparency", "-bool", "true" if vorher == "true" else "false")
    osa('tell application "System Events" to tell appearance preferences to set dark mode to false')
print("Fehler:", len(fehler), fehler)
