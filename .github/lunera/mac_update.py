#!/usr/bin/env python3
"""Update auf dem Mac: altes Lunera anlegen lassen (Konto, Eintrag, Lesezeichen, Kachel), beenden, dasselbe Profil mit dem neuen oeffnen, zweimal.
mac_update.py --alt <lumen alt> --bin <lumen neu> --von 0.8.9 --auf 0.9.2 --out <ordner> --work <ordner> [--ueber <lumen dazwischen>]
Ab 0.9.5: Nach dem Update ist der Vault einmal gesperrt und danach nach jedem Start offen. Alte Fassungen duerfen gesperrt bleiben."""
import argparse
import json
import os
import re
import subprocess
import sys
import threading
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from demo_site import LOGIN  # noqa: E402
from screenshots import Shooter  # noqa: E402
from verify import Check  # noqa: E402

p = argparse.ArgumentParser()
for x in ("alt", "bin", "von", "auf", "out", "work"):
    p.add_argument("--" + x, required=True)
p.add_argument("--ueber", default="")
a = p.parse_args(); a.lang, a.scheme, a.only = "en", "light", ""
KACHEL = '[{"url":"https://www.nasa.gov/","title":"NASA"}]'
neu = a.bin
# LUNERA_BLEIBT=1: Gegenprobe, die an einer alten Fassung den bekannten Fehler finden muss
BLEIBT = os.environ.get("LUNERA_BLEIBT") == "1" or [int(x) for x in a.auf.split(".")[:3]] >= [0, 9, 5]
zuvor = {}
# Ab 0.9.5 merkt sich jede Fassung ihren eigenen Namen im Schluesselbund, der alte bleibt stehen
EIGENE = 1 + ([int(x) for x in a.von.split(".")[:3]] >= [0, 9, 5])
a.bin = a.alt
c = Check(a)
PLACES = 'const { PlacesUtils: P } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs");'


class Rueckfragen:
    """Abfragefenster von macOS mitschreiben: wann eines aufgeht und welche Lunera-Fassung gerade laeuft"""
    def __init__(self):
        self.phase, self.offen, self.neue, self.da = "Anfang", set(), [], False
        w = os.environ.get("LUNERA_RUECKFRAGE", "")
        if os.path.exists(w):
            self.p = subprocess.Popen([w], stdout=subprocess.PIPE, text=True)
            threading.Thread(target=self.lesen, daemon=True).start()

    def lesen(self):
        for z in self.p.stdout:
            zeit, _, n = z.strip().partition(" ")
            jetzt = set(filter(None, n.split(",")))
            self.da = True
            for _ in jetzt - self.offen:
                self.neue.append(self.phase)
            print("RUECKFRAGE %s offen %d, neu %d, waehrend: %s" % (time.strftime("%T", time.localtime(int(zeit))), len(jetzt), len(jetzt - self.offen), self.phase), flush=True)
            self.offen = jetzt

    def jetzt(self, phase):
        self.phase = phase
        print("PHASE %s %s, Abfragefenster offen: %d" % (time.strftime("%T"), phase, len(self.offen)), flush=True)

    def pruefen(self):
        time.sleep(2)
        n = [x for x in self.neue if x.startswith("neu")]
        return self.da and not n, "neue Fassung oeffnete %d Abfragefenster; vorher durch alte Fassungen: %d; noch offen: %d; Beobachter lief: %s" % (len(n), len(self.neue) - len(n), len(self.offen), self.da)


rf = Rueckfragen()


def seite():
    """Laedt eine echte https-Seite, auch wenn noch ein Abfragefenster von macOS offen ist?"""
    r = c.m.run("""const g = W().gBrowser, t0 = Date.now(), t = g.addTab("https://www.wikipedia.org/", { triggeringPrincipal: SYS }); g.selectedTab = t;
      let da = false; while (Date.now() - t0 < 30000 && !da) { await sleep(200); da = !t.hasAttribute("busy") && t.linkedBrowser.currentURI.spec.startsWith("https:") && /wikipedia/i.test(t.label); }
      const ms = Date.now() - t0; g.removeTab(t); return [da, ms];""")
    return r[0], "geladen %s nach %s ms, Abfragefenster offen: %d" % (*r, len(rf.offen))


def version(soll):
    v = c.m.run("return Services.prefs.getStringPref('lunera.version', '?');")
    return v == soll, v


def anlegen():
    c.m.run(PLACES + """await P.bookmarks.insert({ parentGuid: P.bookmarks.toolbarGuid, url: "https://www.wikidata.org/", title: "Update-Probe" });
      Services.prefs.setStringPref("lumen.newtab.tiles", args[0]); return 1;""", KACHEL)
    return c.lock_real()


def beenden(fest=False):
    """fest=True: vorher den schnellen Ausstieg (Stufe 3) erzwingen, als Gegenprobe"""
    datei = [n for _, _, fs in os.walk(os.path.join(a.work, "daten")) for n in fs if n == "key-store.dat"]
    try:
        stufe = c.m.run("""const k = "toolkit.shutdown.fastShutdownStage"; if (args[0]) Services.prefs.getDefaultBranch("").setIntPref(k, 3); return Services.prefs.getIntPref(k, -1);""", fest)
    except Exception as e:
        stufe = "Fehler " + str(e)[:60]
    zusatz = "Stufe vor dem Beenden %s%s, key-store.dat %s" % (stufe, " (erzwungen)" if fest else "", "da" if datei else "fehlt")
    print("STUFE " + zusatz, flush=True)
    try:
        c.m.cmd("Marionette:Quit", {"flags": ["eAttemptQuit"]})
    except Exception:
        pass
    t = time.time()
    try:
        code = c.proc.wait(40)
    except subprocess.TimeoutExpired:
        stapel(); c.proc.kill(); c.proc.wait(20)
        raise
    return code == 0, "Code %s nach %.1f s, %s" % (code, time.time() - t, zusatz)


def stapel():
    """Woran das Beenden haengt: Aufrufe des Hauptfadens und der Faeden, die im Schluesselbund stehen"""
    ziel = os.path.join(a.work, "stapel.txt")
    try:
        subprocess.run(["/usr/bin/sample", str(c.proc.pid), "2", "-file", ziel], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60)
        text = open(ziel, encoding="utf-8", errors="replace").read()
    except (OSError, subprocess.SubprocessError) as e:
        print("HINWEIS kein Stapel: %s" % str(e)[:100], flush=True); return
    faeden = re.split(r"\n(?= {4}\d+ Thread_)", text.split("Call graph:")[-1].split("Total number in stack")[0])
    for n, f in enumerate(faeden[1:]):
        if n == 0 or re.search(r"osclientcerts|OSKeyStore|KeychainSecret|EnterpriseRoots|LoadableCerts|\bSec[A-Z]\w+", f):
            z = [re.sub(r"\s+", " ", x).strip(" +!:|") for x in f.splitlines()]
            print("STAPEL " + "\nSTAPEL ".join(x[:170] for x in z[:1] + z[-45:]), flush=True)


def daten():
    r = c.m.run(c.ACC + PLACES + """A.init(); await A.refresh(); const zu = A.state().locked; if (zu) await A.unlock(args[0]);
      return [(await P.bookmarks.fetch({ url: "https://www.wikidata.org/" }))?.title, Services.prefs.getStringPref("lumen.newtab.tiles", ""), A.state().signedIn, A.state().locked,
        Object.keys((await A.readShared()).localVault.users["demo-konto"].items).length, zu];""", c.pw)
    kachel = "www.nasa.gov" in r[1]
    zuvor["zu"] = r[5]
    return [r[0], kachel, *r[2:5]] == ["Update-Probe", True, True, False, 1], "Lesezeichen %s, Kachel da %s, Konto da %s, nach Passwort gesperrt %s, Eintraege %s (beim Start gesperrt: %s)" % (r[0], kachel, *r[2:])


def speicher():
    """Nur ob es die Dateien gibt und wie viele Namen darin stehen, nie Inhalte. Der Schluesselbund wird mit dem benutzten Namen gefragt."""
    wo = {n: os.path.join(d, n) for d, _, fs in os.walk(os.path.join(a.work, "daten")) for n in fs if n.startswith("key-store")}
    label, eigene = "", 0
    if "key-store.names" in wo:
        with open(wo["key-store.names"], encoding="utf-8") as g:
            j = json.load(g)
        eigene = len(j["own"])
        label = j["own"].get(c.m.run("return Services.prefs.getStringPref('lunera.version', '') + ' ' + Services.appinfo.appBuildID;"), "")
    if not label:
        # Fremde Eintraege nie anfassen: schon die Frage danach kann haengen
        return sorted(wo), False, eigene, "kein eigener Name"
    da = c.m.run('try { return await Cc["@mozilla.org/security/oskeystore;1"].getService(Ci.nsIOSKeyStore).asyncSecretAvailable(args[0]); } catch (e) { return "Fehler " + (e?.name || e); }', label)
    return sorted(wo), True, eigene, da


def offen(start):
    s = speicher()
    text = "beim Start gesperrt %s; Dateien %s, eigener Name %s, Namen %s, Eintrag lesbar %s" % (zuvor.get("zu"), *s)
    gut = "key-store.dat" in s[0] and s[3] is True and s[2] <= EIGENE
    return gut and (start == 1 or zuvor.get("zu") is False), text


def abfrage():
    """Nach dem Update muss der Vault nach dem Master-Passwort fragen, nicht nach der Anmeldung"""
    c.lock_page()
    r = c.js("""const done = arguments[arguments.length - 1]; (async () => { const da = () => document.querySelector("input[type=password]");
      for (let n = 0; n < 60 && !da(); n++) await new Promise(r => setTimeout(r, 300));
      return [!!da(), document.body.innerText.replace(/\\s+/g, " ").trim().slice(0, 220)]; })().then(done, e => done([false, "Fehler " + e]));""")
    c.pic("update-abfrage"); c.close()
    return r[0] and "nlock" in r[1] and "Create account" not in r[1] and "Sign in with" not in r[1], r[1]


def haenger():
    """Zugriff auf einen fremden Eintrag offen halten, dann Lesezeichen und Einstellung setzen und sofort beenden"""
    r = c.m.run(c.ACC + PLACES + """let zurueck = "offen"; Cc["@mozilla.org/security/oskeystore;1"].getService(Ci.nsIOSKeyStore).asyncSecretAvailable("Lunera Vault").then(x => { zurueck = "Antwort " + x; }, () => { zurueck = "Ablehnung"; });
      await sleep(3000); A.lock(); await sleep(400);
      const stufe = Services.prefs.getIntPref("toolkit.shutdown.fastShutdownStage", -1);
      await P.bookmarks.insert({ parentGuid: P.bookmarks.toolbarGuid, url: "https://www.mediawiki.org/", title: "Kurz-vorher" });
      Services.prefs.setStringPref("lunera.probe.vorher", "da"); return [zurueck, stufe];""")
    t = time.time(); gut, code = beenden()
    return gut and r[0] == "offen", "Zugriff %s, Stufe %s, %s nach %.1f s%s" % (*r, code, time.time() - t, "" if r[0] == "offen" else ", Haenger liess sich nicht nachstellen")


def danach():
    r = c.m.run(PLACES + """return [(await P.bookmarks.fetch({ url: "https://www.mediawiki.org/" }))?.title, Services.prefs.getStringPref("lunera.probe.vorher", "fehlt")];""")
    gut, text = daten()
    return r == ["Kurz-vorher", "da"] and gut, "Lesezeichen %s, Einstellung %s; %s" % (*r, text)


def konsole(n):
    """Meldungen des Vaults zum Schluesselbund, nur Text der Meldung"""
    try:
        for z in c.m.run("""return Cc["@mozilla.org/consoleAPI-storage;1"].getService(Ci.nsIConsoleAPIStorage).getEvents().map(e => [...(e.arguments || [])].map(x => String(x?.message || x?.name || x)).join(" ")).filter(t => t.includes("Lunera Konto")).map(t => t.slice(0, 200));"""):
            print("KONSOLE %s Start: %s" % (n, z), flush=True)
    except Exception as e:
        print("HINWEIS Konsole nicht lesbar: %s" % str(e)[:80], flush=True)


def ton():
    """Ein bestehendes Profil behaelt seinen bisherigen Farbton; Kobalt gilt nur fuer neue."""
    r = c.m.run("return ['lumen.design.tint', 'lumen.design.backdrop'].map(k => Services.prefs.getStringPref(k, '?'));")
    return r[0] == vorher[0], "vorher %s, nachher %s" % (vorher, r)


def lesbar():
    c.lock_page()
    r = c.js("""const done = arguments[arguments.length - 1]; (async () => { const l = () => [...document.querySelectorAll("[data-item]")].map(e => e.innerText.replace(/\\s+/g, " ").trim());
      for (let n = 0; n < 50 && !l().length; n++) await new Promise(r => setTimeout(r, 300)); return l(); })().then(done, e => done("Fehler " + e));""")
    c.pic("update-vault"); c.close()
    return len(r) == 1 and "Stadtbibliothek" in r[0], r


def ausfuellen():
    c.m.run("for (const [k, v] of Object.entries(args[0])) Services.prefs[typeof v == 'number' ? 'setIntPref' : 'setStringPref'](k, v); return 1;", c.site.prefs())
    try:
        c.tab("https://" + LOGIN + "/", 2500)
        # Eine offene Rueckfrage von macOS nimmt dem Fenster den Fokus, dann oeffnet die Seite keine Auswahl
        for n in range(1, 11):
            c.front()
            aktiv = c.m.run("return [Services.focus.activeWindow === W(), W().document.hasFocus()];")
            if all(aktiv):
                break
            time.sleep(2)
        print("FENSTER vor dem Ausfuellen: aktiv %s, Versuche %d" % (aktiv, n), flush=True)
        if not all(aktiv):
            # Nach dem harten Ende von 0.9.4 bleibt manchmal der Finder vorn. Dann das laufende Lunera nach vorn holen wie mit einem Klick im Dock
            app = c.a.bin.split("/Contents/")[0]
            r = subprocess.run(["/usr/bin/open", "-a", app], capture_output=True, text=True, timeout=30)
            time.sleep(3)
            aktiv = c.m.run("return [Services.focus.activeWindow === W(), W().document.hasFocus()];")
            z = subprocess.run(["/usr/bin/pgrep", "-x", "lumen"], capture_output=True, text=True).stdout.split()
            print("FENSTER nach vorn geholt: aktiv %s, open Code %s, Prozesse %d" % (aktiv, r.returncode, len(z)), flush=True)
        try:
            c.fill_login()
        except Exception as e:
            c.pic("ausfuellen-fehlt")
            if not os.environ.get("LUNERA_OHNE_SCHIRM"):
                subprocess.run(["/usr/sbin/screencapture", "-x", os.path.join(a.out, "ausfuellen-fehlt-schirm.png")], timeout=20)
            lage = c.js("const u = document.querySelector('lunera-vault-ui'); return [document.hasFocus(), document.activeElement?.name || document.activeElement?.localName, !!u, !!u?.openOrClosedShadowRoot?.querySelector('.panel')];", system=True)
            raise RuntimeError("%s; Fenster aktiv %s; Seite [Fokus, Feld, Vault da, Auswahl da] %s; Vault gesperrt %s" % (e, aktiv, lage, c.m.run(c.ACC + "return A.state().locked;")))
        c.close()
    finally:
        c.m.run("for (const k of args[0]) Services.prefs.clearUserPref(k); return 1;", list(c.site.prefs()))
    return True, "alter Eintrag fuellt die Anmeldeseite aus"


def zwischen():
    """0.9.4 darf auf Leihrechnern am Schluesselbund haengen (bekannt, niemand klickt dort). Nur der Stand zaehlt, danach wird sie notfalls hart beendet."""
    for n, f in (("Daten", daten), ("Beenden", beenden)):
        try:
            print("STAND Zwischenfassung, %s: %s" % (n, f()), flush=True)
        except Exception as e:
            print("STAND Zwischenfassung, %s: haengt, %s" % (n, str(e)[:60]), flush=True)
    if c.proc.poll() is None:
        c.proc.kill(); c.proc.wait(20)


NORMAL = int(os.environ.get("LUNERA_NORMAL", "0"))
HAENGER = os.environ.get("LUNERA_OHNE_HAENGER") != "1"
SCHLEIFE = int(os.environ.get("LUNERA_SCHLEIFE", "0")) if HAENGER else 0
try:
    rf.jetzt("alt " + a.von)
    Shooter.start(c)
    c.m.run('Cc["@mozilla.org/security/x509certdb;1"].getService(Ci.nsIX509CertDB).addCertFromBase64(args[0], "C,,"); return 1;', c.site.ca)
    c.check("Update: alte Version", lambda: version(a.von))
    vorher = c.m.run("return ['lumen.design.tint', 'lumen.design.backdrop'].map(k => Services.prefs.getStringPref(k, '?'));")
    c.check("Update: Daten anlegen", anlegen)
    c.check("Update: altes Lunera beenden", beenden)
    if a.ueber:
        a.bin = a.ueber
        rf.jetzt("alt Zwischenfassung")
        c.restart_same()
        zwischen()
    if os.environ.get("LUNERA_BLOCKIERT") == "1":
        import mac_blockiert
        sys.exit(0 if mac_blockiert.lauf(c, neu, a.ueber) else 1)
    a.bin = neu
    for i, n in enumerate(("erster", "zweiter", "dritter")[:3 if BLEIBT else 2], 1):
        rf.jetzt("neu %s Start" % n)
        c.restart_same()
        c.check("Update: %s Start, Version" % n, lambda: version(a.auf))
        if BLEIBT and n == "erster":
            c.check("Update: fragt nach dem Master-Passwort", abfrage)
        c.check("Update: %s Start, Daten" % n, daten)
        c.check("Update: %s Start, Farbton" % n, ton)
        if BLEIBT:
            c.check("Update: %s Start, Seite laden" % n, seite)
        if BLEIBT:
            c.check("Update: %s Start, Vault offen" % n, lambda: offen(i))
            konsole(n)
        if n == "erster":
            c.check("Update: Eintrag lesbar", lesbar)
            c.check("Update: Ausfuellen", ausfuellen)
            c.pic("update-fenster")
        c.check("Update: %s Start, Beenden" % n, beenden)
    for n in range(NORMAL if BLEIBT else 0):
        rf.jetzt("neu Beenden %d" % (n + 1))
        c.restart_same(); c.check("Beenden %d: Seite laden" % (n + 1), seite); c.check("Beenden %d: Daten" % (n + 1), daten); c.check("Beenden %d: Beenden" % (n + 1), beenden)
    if BLEIBT:
        c.check("Update: neue Fassung oeffnet keine Abfrage von macOS", rf.pruefen)
    if BLEIBT and HAENGER:
        rf.jetzt("absichtlicher Zugriff auf den fremden Eintrag")
        c.restart_same()
        c.check("Update: Beenden waehrend der Zugriff haengt", haenger)
        c.restart_same()
        c.check("Update: danach alles da", danach)
        konsole("danach")
        c.check("Update: danach Beenden", beenden)
        for n in range(SCHLEIFE):
            c.restart_same(); c.check("Schleife %d: Beenden waehrend der Zugriff haengt" % (n + 1), haenger)
            c.restart_same(); c.check("Schleife %d: danach Daten" % (n + 1), daten); konsole("Schleife %d" % (n + 1))
            c.check("Schleife %d: danach Beenden" % (n + 1), lambda: beenden(n % 2 == 1 and os.environ.get("LUNERA_GEGENPROBE") == "1"))
finally:
    c.stop()
    c.site.close()
    if getattr(rf, "p", None):
        rf.p.terminate()
schlecht = [r[0] for r in c.rows if not r[1]]
print("Update: %d von %d bestanden %s" % (len(c.rows) - len(schlecht), len(c.rows), schlecht or ""))
sys.exit(1 if schlecht or len(c.rows) != (25 + 3 * HAENGER + 3 * SCHLEIFE + 3 * NORMAL if BLEIBT else 13) else 0)
