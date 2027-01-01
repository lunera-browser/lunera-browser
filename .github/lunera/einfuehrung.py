#!/usr/bin/env python3
"""einfuehrung.py --bin <programm> --lang <sprache> --scheme light|dark --out <ordner> --work <ordner> [--texte|--farben]
Echter erster Start im eigenen kleinen Fenster. Jeder Schritt der Einfuehrung als Bild, Lage und Verhalten der drei Knoepfe von macOS, dazu alle Texte aus Einfuehrung, Import und Einstellungen in einstellungen-<sprache>.json"""
import argparse, json, os, subprocess, sys, time
from screenshots import Shooter

p = argparse.ArgumentParser()
for x in ("bin", "lang", "scheme", "out", "work"):
    p.add_argument("--" + x, required=True)
p.add_argument("--texte", action="store_true")
p.add_argument("--farben", action="store_true", help="nur das Bild der Farbauswahl, Werkseinstellung gewaehlt")
p.add_argument("--szene9", action="store_true", help="nur das Feld der Farbauswahl in 4x: erst Light, dann Dark angeklickt, Kobalt gewaehlt")
p.add_argument("--ziehen", action="store_true", help="nur: Fenster ueberall anfassbar, Bedienelemente ausgenommen")
a = p.parse_args()
s = Shooter(a)
# Wie beim ersten Start: keine eigenen lumen-Werte im Profil, sonst gilt es als benutzt
s.extra_prefs = {"lumen.onboarded": None, "lumen.ui.lang": None, "sidebar.verticalTabs": None}
s.groesse_lassen = True
MAC = sys.platform == "darwin"
fehler = 0
suf = "%s-%s" % ({"light": "hell", "dark": "dunkel"}[a.scheme], a.lang)
DOC = "const d = settingsDoc(); const win = d.defaultView;"
SICHTBAR = r"""
const texte = root => { const o = []; const t = d.createTreeWalker(root, 4); while (t.nextNode()) { const v = t.currentNode.data.trim(); const e = t.currentNode.parentElement;
  if (v && e.checkVisibility()) o.push(v); } return o; };
const breit = root => [...root.querySelectorAll("*")].filter(e => e.checkVisibility() && !e.closest("svg") && (e.scrollWidth > e.clientWidth + 1) && e.clientWidth > 0 && win.getComputedStyle(e).overflowX != "visible").map(e => (e.className || e.tagName) + ": " + e.textContent.slice(0, 50));
"""


def ok(name, v, info=""):
    global fehler
    fehler += not v
    print("OK    " if v else "FEHLER", name, info, flush=True)


KNOEPFE = """tell application "System Events" to tell (first process whose unix id is %d)
set o to ""
repeat with b in (get buttons of window 1)
set r to subrole of b as text
if r is in {"AXCloseButton", "AXMinimizeButton", "AXFullScreenButton", "AXZoomButton"} then
set {x, y} to position of b
set {w, h} to size of b
set o to o & r & " " & x & " " & y & " " & w & " " & h & " " & (enabled of b) & linefeed
end if
end repeat
return o
end tell"""


def osa(t):
    try:
        r = subprocess.run(["osascript", "-e", t], capture_output=True, text=True, timeout=40)
        return (r.stdout + r.stderr).strip()
    except subprocess.TimeoutExpired:
        return "Zeitgrenze"


def bis(art):
    """Bis zu 20 s auf den Fensterzustand warten, die Leihrechner zeichnen Bewegungen langsam"""
    for _ in range(20):
        f = s.m.run(FENSTER)
        if f["art"] == art:
            break
        time.sleep(1)
    time.sleep(1.5)
    return s.m.run(FENSTER)


def druck(art):
    return osa('tell application "System Events" to tell (first process whose unix id is %d) to click (first button of window 1 whose subrole is "%s")' % (s.proc.pid, art))


FENSTER = "const w = W(); return { art: w.windowState, klein: w.document.documentElement.hasAttribute('lumen-welcome'), b: w.outerWidth, h: w.outerHeight, x: w.screenX, y: w.screenY, frei: [w.screen.availWidth, w.screen.availHeight], url: w.gBrowser.selectedBrowser.currentURI.spec, tabs: w.gBrowser.tabs.length, punkt: [...(settingsDoc()?.querySelectorAll('.wl-dots span') || [])].findIndex(e => e.className == 'on') };"
lage = []


def knoepfe(schritt):
    """Alle drei Knoepfe da, links oben, immer an derselben Stelle und nirgends ueber Text oder Bedienung"""
    if not MAC:
        return
    s.front()
    k = {}
    roh = osa(KNOEPFE % s.proc.pid)
    for z in roh.splitlines():
        t = z.split()
        if len(t) == 6 and t[0].startswith("AX"):
            k[t[0]] = [int(x) for x in t[1:5]] + [t[5]]
    f = s.m.run(FENSTER)
    # Kaesten der sichtbaren Inhalte, umgerechnet auf den Bildschirm
    inhalt = s.m.run("""const w = W(), d = settingsDoc(), b = w.gBrowser.selectedBrowser; const x = b.screenX, y = b.screenY;
      return [...d.querySelectorAll('.panel.welcome :is(h1, h2, p, button, svg, .wl-kicker, .hint)')].filter(e => e.checkVisibility() && !e.closest('.out')).map(e => { const r = e.getBoundingClientRect(); return [x + r.x, y + r.y, r.width, r.height, e.textContent.slice(0, 30)]; });""")
    ok("drei Knoepfe " + schritt, len(k) == 3 and all(v[4] == "true" for v in k.values()), k or roh)
    if len(k) != 3:
        return
    rel = sorted([v[0] - f["x"], v[1] - f["y"], v[2], v[3]] for v in k.values())
    lage.append(rel)
    ok("oben links " + schritt, all(r[0] < 90 and r[1] < 36 for r in rel), rel)
    ok("selbe Stelle " + schritt, rel == lage[0], rel)
    drauf = [i for i in inhalt for v in k.values() if i[0] < v[0] + v[2] and v[0] < i[0] + i[2] and i[1] < v[1] + v[3] and v[1] < i[1] + i[3]]
    ok("nichts verdeckt " + schritt, not drauf, drauf)


def helfer():
    h = os.path.join(os.path.dirname(os.path.abspath(a.work)), "helfer")
    if not os.path.exists(h):
        q = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "mac_tasten.py"), encoding="utf-8").read()
        open(h + ".swift", "w").write(q.split('HELFER = r"""', 1)[1].split('"""', 1)[0]); subprocess.run(["swiftc", "-O", h + ".swift", "-o", h], timeout=300)
    return h


def knopfklicks(h):
    """Fensterknoepfe von macOS mit echten Mausklicks, zuletzt Schliessen"""
    s.m.run("W().moveTo(300, 200); await sleep(1200); return 1;"); s.front(); time.sleep(.8)
    k = {}
    for z in osa(KNOEPFE % s.proc.pid).splitlines():
        t = z.split()
        if len(t) == 6 and t[0].startswith("AX"):
            k[t[0]] = [int(t[1]) + int(t[3]) // 2, int(t[2]) + int(t[4]) // 2, t[5]]
    ok("drei Fensterknoepfe bedienbar", len(k) == 3 and all(v[2] == "true" for v in k.values()), k)
    klick = lambda a: subprocess.run([h, "klick", "-", str(k[a][0]), str(k[a][1])], timeout=20)
    if s.kann_minimieren():
        for a, art in (("AXMinimizeButton", 2), ("AXFullScreenButton", 4)):
            if a in k:
                klick(a); f = bis(art); ok("Klick " + a, f["art"] == art, f)
                s.m.run("const w = W(); if (w.fullScreen) w.fullScreen = false; else w.restore(); return 1;"); bis(3); time.sleep(3); s.front()
    else:
        print("HINWEIS Minimieren und Vollbild auf diesem Rechner nicht pruefbar")
    if "AXCloseButton" in k:
        fenster = 'tell application "System Events" to tell (first process whose unix id is %d) to count windows' % s.proc.pid
        vor = osa(fenster); klick("AXCloseButton"); time.sleep(4); nach = osa(fenster)
        ok("Klick auf Schliessen", vor == "1" and nach == "0" or s.proc.poll() is not None, (vor, nach))


def ziehen():
    """Echte Mausbewegungen vom System: 80 nach rechts, 40 nach unten. Auf Flaeche und Text wandert das Fenster mit, auf Bedienelementen bleibt es stehen"""
    h = helfer()

    def zug(name, stelle, soll):
        r = s.m.run("const w = W(); w.moveTo(300, 200); await sleep(1200);" + DOC + "const b = w.gBrowser.selectedBrowser, p = (() => { %s })(); if (!p) return null; const e = d.elementFromPoint(p[0], p[1]); return { x: b.screenX + p[0], y: b.screenY + p[1], von: [w.screenX, w.screenY], trifft: e?.localName + '.' + (e?.getAttribute('class') || '') };" % stelle)
        if not r:
            return ok("Ziehen: " + name, False, "Stelle nicht gefunden")
        s.front(); time.sleep(.8)
        subprocess.run([h, "zieh", "-", str(r["x"]), str(r["y"])], timeout=20); time.sleep(1.5)
        n = s.m.run("return [W().screenX, W().screenY];")
        weg = [n[0] - r["von"][0], n[1] - r["von"][1]]
        ok("Ziehen: " + name, weg[0] > 50 and weg[1] > 20 if soll else weg == [0, 0], "%s bewegt %s, soll %s" % (r["trifft"], weg, "wandern" if soll else "stehen"))

    mitte = "const e = [...d.querySelectorAll('%s')].find(e => e.checkVisibility() && !e.closest('.out')); if (!e) return null; const r = e.getBoundingClientRect(); return [r.x + r.width / 2, r.y + r.height / 2];"
    ok("Ziehen erlaubt", s.m.run("return settingsDoc().defaultView.docShell.windowDraggingAllowed;"))
    n = s.m.run(DOC + "return d.querySelectorAll('.wl-dots span').length;")
    for i in range(1, n + 1):
        zug("Schritt %d, Ueberschrift" % i, mitte % ".wl-view :is(h1, h2)", True)
        zug("Schritt %d, linker Rand" % i, "return [12, win.innerHeight / 2];", True)
        zug("Schritt %d, unterer Rand" % i, "return [win.innerWidth / 2, win.innerHeight - 8];", True)
        zug("Schritt %d, Knopf Weiter" % i, mitte % ".wl-foot .btn-primary", False)
        if s.m.run(DOC + "return [...d.querySelectorAll('.wl-view:not(.out) :is(.tint-card, .wl-choice, .wl-action, select, input)')].some(e => e.checkVisibility());"):
            zug("Schritt %d, Auswahl" % i, mitte % ".wl-view:not(.out) :is(.tint-card, .wl-choice, .wl-action, select, input)", False)
        f = s.m.run(FENSTER)
        ok("Schritt %d steht noch" % i, f["klein"] and f["punkt"] == i - 1, f)
        if i < n:
            s.m.run(DOC + "d.querySelector('.wl-foot .btn-primary').click(); await sleep(1500); return 1;")
    knopfklicks(h)
    sys.exit(1 if fehler else 0)


def eigene_farbe():
    """Eigene Farbe: echter Klick, damit der Farbwaehler von macOS aufgehen darf; danach wieder zu und die alte Farbe zurueck"""
    kasten = DOC + """const e = d.querySelector('.wl-view:not(.out) .tint-own'), g = e?.parentNode; if (!e) return null; e.scrollIntoView({ block: 'center', behavior: 'instant' }); await sleep(400);
      const r = e.getBoundingClientRect(), b = W().gBrowser.selectedBrowser; return { x: Math.round(b.screenX + r.x + r.width / 2), y: Math.round(b.screenY + r.y + r.height / 2), karten: g.children.length, aktiv: e.classList.contains('active'), vorher: [...g.children].findIndex(c => c.classList.contains('active')) };"""
    r = s.m.run(kasten)
    if not r:
        return
    ok("zwoelf Farben und die eigene", r["karten"] == 13, r)
    fenster = 'tell application "System Events" to tell (first process whose unix id is %d) to get name of windows' % s.proc.pid
    s.front(); vor = osa(fenster)
    h = helfer()
    print("       Klick:", subprocess.run([h, "klick", "-", str(r["x"]), str(r["y"])], timeout=20).returncode); time.sleep(3)
    nach, n = osa(fenster), s.m.run(kasten)
    subprocess.run(["screencapture", "-x", os.path.join(s.out, "einfuehrung-farbwaehler-" + suf + ".png")])
    ok("eigene Farbe gewaehlt", n["aktiv"], n)
    ok("Farbwaehler von macOS offen", nach != vor, (vor, nach))
    if nach != vor:
        osa('tell application "System Events" to tell (first process whose unix id is %d) to click (first button of (first window whose name is not "" and subrole is not "AXStandardWindow") whose subrole is "AXCloseButton")' % s.proc.pid); time.sleep(1.5)
        zu = osa(fenster); ok("Farbwaehler wieder zu", zu == vor, zu)
    s.m.run(DOC + "d.querySelectorAll('.tint-grid > *')[args[0]]?.click(); await sleep(800); return 1;", max(r["vorher"], 0))


def farbauswahl():
    """Zweiter Schritt, nichts angeklickt: Kobalt gewaehlt, alle Kacheln ganz im Fenster. Ganzer Bildschirm wie bei 0.9.1, damit der Zuschnitt passt"""
    s.m.run(DOC + "d.querySelector('.wl-foot .btn-primary').click(); await sleep(1500); return 1;")
    r = s.m.run(DOC + """const v = d.querySelector('.wl-view:not(.out)'), k = [...v.querySelectorAll('.tint-card')], q = v.getBoundingClientRect();
      return { aktiv: k.filter(e => e.classList.contains('active')).map(e => e.dataset.k), namen: k.map(e => e.textContent.trim()), ganz: k.every(e => { const r = e.getBoundingClientRect(); return r.top >= q.top - 1 && r.bottom <= q.bottom + 1 && r.left >= q.left - 1 && r.right <= q.right + 1; }), rollt: v.scrollHeight > v.clientHeight + 1 };""")
    ok("Kobalt gewaehlt", r["aktiv"] == ["kobalt"], r["aktiv"])
    ok("zwoelf Farben und die eigene", len(r["namen"]) == 13, r["namen"])
    ok("alle Kacheln ganz im Bild", r["ganz"] and not r["rollt"], r)
    if MAC:
        s.front(); time.sleep(1)
        subprocess.run(["screencapture", "-x", os.path.join(s.out, "einfuehrung-farbwaehler-" + suf + ".png")], timeout=20)
    s.nah("einfuehrung-farbwaehler-" + suf, s.m.run(DOC + "const w = W(), b = w.gBrowser.selectedBrowser.getBoundingClientRect(), r = d.querySelector('.wl-view:not(.out)').getBoundingClientRect(); return { x: b.left + r.x, y: b.top + r.y, w: r.width, h: r.height };"))
    sys.exit(1 if fehler else 0)


def szene9():
    s.m.run(DOC + "d.querySelector('.wl-foot .btn-primary').click(); await sleep(1500); return 1;")
    for name, wort in (("hell", "Light"), ("dunkel", "Dark")):
        r = s.m.run(DOC + """const v = d.querySelector('.wl-view:not(.out)'), b = [...v.querySelectorAll('.segmented button')].find(e => e.textContent.trim() == args[0]); b.click(); await sleep(2500); d.activeElement?.blur();
          const k = [...v.querySelectorAll('.tint-card')], w = W(), o = w.gBrowser.selectedBrowser.getBoundingClientRect(), q = v.getBoundingClientRect(); await sleep(400);
          return { an: b.classList.contains('active'), farbe: k.filter(e => e.classList.contains('active')).map(e => e.dataset.k), zahl: k.length, namen: k.map(e => e.textContent.trim()), box: { x: Math.floor(o.left + q.x), y: Math.floor(o.top + q.y), w: Math.ceil(q.width / 2) * 2, h: Math.ceil(q.height / 2) * 2 } };""", wort)
        ok("%s gewaehlt, Kobalt, 13 Kacheln" % wort, r["an"] and r["farbe"] == ["kobalt"] and r["zahl"] == 13, r)
        s.nah("farbwahl-%s-en" % name, r["box"], rand=16)
    sys.exit(1 if fehler else 0)


def warten():
    s.m.run("""for (let i = 0; i < 120; i++) { await sleep(150); if (settingsDoc()?.querySelector(".panel.welcome .wl-view")) break; } await sleep(900); return 1;""")


try:
    s.start()
    warten()
    f = s.m.run(FENSTER)
    ok("eigenes kleines Fenster", f["klein"] and f["b"] <= 760 and f["h"] <= 700, f)
    if a.szene9:
        szene9()
    if a.farben:
        farbauswahl()
    if a.ziehen:
        ziehen()
    if a.lang != "en":
        # Erst jetzt umstellen, vorher waere das Profil "benutzt"
        s.m.run("Services.prefs.setStringPref('lumen.ui.lang', args[0]); W().gBrowser.selectedBrowser.reload(); await sleep(1500); return 1;", a.lang)
        warten()
    n = s.m.run(DOC + "return d.querySelectorAll('.wl-dots span').length;")
    out = {"schritte": []}
    for i in range(n):
        out["schritte"].append(s.m.run(DOC + SICHTBAR + "const v = d.querySelector('.wl-view:not(.out)'); const p = d.querySelector('.panel.welcome'); return { texte: texte(p), zuBreit: breit(p), hoch: v.scrollHeight > v.clientHeight + 1, schrift: win.getComputedStyle(v).fontFamily };"))
        if not a.texte:
            s.shot("einfuehrung-%d-%s" % (i + 1, suf))
            knoepfe("Schritt %d" % (i + 1))
        if MAC and not a.texte:
            eigene_farbe()
        if i == 2 and not a.texte:
            s.m.run(DOC + "d.querySelectorAll('.wl-choice')[1].click(); await sleep(1500); return 1;")
            s.shot("einfuehrung-3-tabs-oben-" + suf)
            knoepfe("Schritt 3 mit Tabs oben")
            s.m.run(DOC + "d.querySelectorAll('.wl-choice')[0].click(); await sleep(1500); return 1;")
        if i == 4:
            q = s.m.run(DOC + SICHTBAR + "d.querySelector('.wl-actions .wl-action').click(); for (let i = 0; i < 60 && d.querySelector('.wl-picker').hidden; i++) await sleep(200); await sleep(300); return texte(d.querySelector('.panel.welcome'));")
            out["import"] = q
            if not a.texte:
                s.shot("einfuehrung-5-import-" + suf)
        if i < n - 1:
            s.m.run(DOC + "d.querySelector('.wl-foot .btn-primary').click(); await sleep(700); return 1;")
    if MAC and not a.texte and not s.kann_minimieren():
        print("HINWEIS Minimieren und Vollbild hier nicht pruefbar, siehe Gegenprobe")
    elif MAC and not a.texte:
        g = druck("AXMinimizeButton"); f = bis(2); print("       Minimieren:", g)
        ok("Minimieren behaelt den Schritt", f["art"] == 2 and f["punkt"] == n - 1, f)
        s.m.run("W().restore(); return 1;"); bis(3)
        if a.scheme == "dark":
            g = druck("AXFullScreenButton"); f = bis(4); print("       Vergroessern:", g)
            ok("Vergroessern: Vollbild, Schritt bleibt", f["art"] == 4 and f["punkt"] == n - 1, f)
            subprocess.run(["screencapture", "-x", os.path.join(s.out, "einfuehrung-vollbild-" + suf + ".png")])
    s.m.run(DOC + "d.querySelector('.wl-foot .btn-primary').click(); await sleep(2500); return 1;")
    voll = lambda f: f["b"] >= f["frei"][0] - 40 and f["h"] >= f["frei"][1] - 40
    for _ in range(15):
        f = s.m.run(FENSTER)
        if f["art"] == 4 or voll(f):
            break
        time.sleep(1)
    if f["art"] == 4:
        s.m.run("W().fullScreen = false; await sleep(5000); return 1;")
        f = s.m.run(FENSTER)
    ok("danach Startseite, bildschirmfuellend", not f["klein"] and f["url"].endswith("/altui/newtab.html") and f["b"] >= f["frei"][0] - 40 and f["h"] >= f["frei"][1] - 40, f)
    if not a.texte:
        s.shot("einfuehrung-danach-" + suf)
    s.m.run("""const w = W(); w.gBrowser.selectedTab = w.gBrowser.addTrustedTab("chrome://browser/content/lumen/altui/settings.html"); await sleep(1500); return 1;""")
    s.m.run(DOC + "for (let i = 0; i < 40 && !d.querySelector('.set-sec'); i++) await sleep(200); const k = d.querySelector('[aria-controls=hk-list]'); if (k && d.getElementById('hk-list').hidden) k.click(); await sleep(300); return 1;")
    out["einstellungen"] = s.m.run(DOC + SICHTBAR + "for (let i = 0; i < 40 && !d.querySelector('.set-sec'); i++) await sleep(200); await sleep(800); return texte(d.querySelector('.set-page'));")
    out["tasten"] = s.m.run(DOC + "return [...d.querySelectorAll('.hk-row')].map(r => [r.querySelector('.hk-name').textContent, ...[...r.querySelectorAll('kbd')].map(k => k.textContent)]);")
    if not a.texte:
        for k, sec in (("tasten", ".hk-box"), ("ende", ".def-ctl")):
            s.m.run(DOC + "d.querySelector('%s').scrollIntoView({ block: 'start', behavior: 'instant' }); await sleep(600); return 1;" % sec)
            s.shot("einstellungen-%s-%s" % (k, suf))
    json.dump(out, open(os.path.join(s.out, "einstellungen-%s.json" % a.lang), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    if MAC and a.scheme == "light" and not a.texte:
        # Schliessen mitten in der Einfuehrung: wie unter Windows kommt sie nicht wieder, danach ein normales Fenster
        s.stop(); s.start(); warten()
        druck("AXCloseButton"); time.sleep(4)
        ok("Lunera laeuft nach dem Schliessen weiter", s.proc.poll() is None)
        osa('tell application "System Events" to tell (first process whose unix id is %d) to set frontmost to true' % s.proc.pid)
        osa('tell application "System Events" to keystroke "n" using command down'); time.sleep(6)
        h = s.m.cmd("WebDriver:GetWindowHandles")
        h = h.get("value", h) if isinstance(h, dict) else h
        ok("neues Fenster nach dem Schliessen", len(h) == 1, h)
        if h:
            s.m.cmd("WebDriver:SwitchToWindow", {"handle": h[0], "focus": True})
            f = s.m.run(FENSTER)
            ok("normales Fenster statt Einfuehrung", not f["klein"] and f["b"] > 760 and "welcome" not in f["url"], f)
            s.shot("einfuehrung-nach-schliessen-" + suf)
finally:
    print("Fehler:", fehler)
    s.stop()
