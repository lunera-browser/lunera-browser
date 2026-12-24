#!/usr/bin/env python3
"""Update auf dem Mac: altes Lunera anlegen lassen (Konto, Eintrag, Lesezeichen, Kachel), beenden, dasselbe Profil mit dem neuen oeffnen, zweimal.
mac_update.py --alt <lumen alt> --bin <lumen neu> --von 0.8.9 --auf 0.9.2 --out <ordner> --work <ordner>"""
import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from demo_site import LOGIN  # noqa: E402
from screenshots import Shooter  # noqa: E402
from verify import Check  # noqa: E402

p = argparse.ArgumentParser()
for x in ("alt", "bin", "von", "auf", "out", "work"):
    p.add_argument("--" + x, required=True)
a = p.parse_args(); a.lang, a.scheme, a.only = "en", "light", ""
KACHEL = '[{"url":"https://www.nasa.gov/","title":"NASA"}]'
neu = a.bin
a.bin = a.alt
c = Check(a)
PLACES = 'const { PlacesUtils: P } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs");'


def version(soll):
    v = c.m.run("return Services.prefs.getStringPref('lunera.version', '?');")
    return v == soll, v


def anlegen():
    c.m.run(PLACES + """await P.bookmarks.insert({ parentGuid: P.bookmarks.toolbarGuid, url: "https://www.wikidata.org/", title: "Update-Probe" });
      Services.prefs.setStringPref("lumen.newtab.tiles", args[0]); return 1;""", KACHEL)
    return c.lock_real()


def beenden():
    try:
        c.m.cmd("Marionette:Quit", {"flags": ["eAttemptQuit"]})
    except Exception:
        pass
    code = c.proc.wait(40)
    return code == 0, "Code %s" % code


def daten():
    r = c.m.run(c.ACC + PLACES + """A.init(); await A.refresh(); const zu = A.state().locked; if (zu) await A.unlock(args[0]);
      return [(await P.bookmarks.fetch({ url: "https://www.wikidata.org/" }))?.title, Services.prefs.getStringPref("lumen.newtab.tiles", ""), A.state().signedIn, A.state().locked,
        Object.keys((await A.readShared()).localVault.users["demo-konto"].items).length, zu];""", c.pw)
    kachel = "www.nasa.gov" in r[1]
    return [r[0], kachel, *r[2:5]] == ["Update-Probe", True, True, False, 1], "Lesezeichen %s, Kachel da %s, Konto da %s, nach Passwort gesperrt %s, Eintraege %s (beim Start gesperrt: %s)" % (r[0], kachel, *r[2:])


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
        c.tab("https://" + LOGIN + "/", 2500); c.front(); c.fill_login(); c.close()
    finally:
        c.m.run("for (const k of args[0]) Services.prefs.clearUserPref(k); return 1;", list(c.site.prefs()))
    return True, "alter Eintrag fuellt die Anmeldeseite aus"


try:
    Shooter.start(c)
    c.m.run('Cc["@mozilla.org/security/x509certdb;1"].getService(Ci.nsIX509CertDB).addCertFromBase64(args[0], "C,,"); return 1;', c.site.ca)
    c.check("Update: alte Version", lambda: version(a.von))
    vorher = c.m.run("return ['lumen.design.tint', 'lumen.design.backdrop'].map(k => Services.prefs.getStringPref(k, '?'));")
    c.check("Update: Daten anlegen", anlegen)
    c.check("Update: altes Lunera beenden", beenden)
    a.bin = neu
    for n in ("erster", "zweiter"):
        c.restart_same()
        c.check("Update: %s Start, Version" % n, lambda: version(a.auf))
        c.check("Update: %s Start, Daten" % n, daten)
        c.check("Update: %s Start, Farbton" % n, ton)
        if n == "erster":
            c.check("Update: Eintrag lesbar", lesbar)
            c.check("Update: Ausfuellen", ausfuellen)
            c.pic("update-fenster")
        c.check("Update: %s Start, Beenden" % n, beenden)
finally:
    c.stop()
    c.site.close()
schlecht = [r[0] for r in c.rows if not r[1]]
print("Update: %d von %d bestanden %s" % (len(c.rows) - len(schlecht), len(c.rows), schlecht or ""))
sys.exit(1 if schlecht or len(c.rows) != 13 else 0)
