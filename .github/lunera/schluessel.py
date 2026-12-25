#!/usr/bin/env python3
"""Vault und Neustart, dazu was der Schluesselbund antwortet. Schreibt keine Schluessel, Passwoerter oder Eintraege.
schluessel.py --bin <lumen> --out <ordner> --work <ordner> [--anlegen: nur Konto und Eintrag anlegen, dann beenden]"""
import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from screenshots import Shooter  # noqa: E402
from verify import Check  # noqa: E402

p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
p.add_argument("--anlegen", action="store_true")
a = p.parse_args()
a.lang, a.scheme, a.only = "en", "light", ""
c = Check(a)


def stand(wann):
    try:
        namen = next((os.path.join(d, "key-store.names") for d, _, n in os.walk(os.path.join(a.work, "daten")) if "key-store.names" in n), os.path.join(a.work, "daten", "key-store.names"))
        r = c.m.run(c.ACC + """const s = A.state(); let da = "kein eigener Name"; try {
            const { own } = JSON.parse(await IOUtils.readUTF8(args[0])), name = own[Services.prefs.getStringPref("lunera.version", "") + " " + Services.appinfo.appBuildID];
            if (name) da = await Cc["@mozilla.org/security/oskeystore;1"].getService(Ci.nsIOSKeyStore).asyncSecretAvailable(name); } catch (e) { da = "Fehler " + (e?.name || e?.result || e); }
          const z = Cc["@mozilla.org/consoleAPI-storage;1"].getService(Ci.nsIConsoleAPIStorage).getEvents().map(e => [...(e.arguments || [])].map(x => String(x?.message || x?.name || x)).join(" ")).filter(t => t.includes("Lunera Konto")).map(t => t.slice(0, 200));
          return [Services.prefs.getStringPref("lunera.version", "?"), s.signedIn, s.locked, da, z];""", namen)
    except Exception as e:
        print("HINWEIS Stand %s nicht lesbar: %s" % (wann, (str(e).splitlines() or [repr(e)])[0]), flush=True)
        return
    datei = [f for _, _, n in os.walk(os.path.join(a.work, "daten")) for f in n if f.startswith("key-store")]
    print("STAND %s: Version %s, angemeldet %s, gesperrt %s, Eintrag im Schluesselbund %s, Datei %s" % (wann, *r[:4], datei or "keine"), flush=True)
    for z in r[4]:
        print("KONSOLE " + z, flush=True)


neustart, n = c.restart_same, [0]


def wieder():
    neustart()
    n[0] += 1
    stand("nach Neustart %d" % n[0])


c.restart_same = wieder
try:
    Shooter.start(c)
    c.m.run('Cc["@mozilla.org/security/x509certdb;1"].getService(Ci.nsIX509CertDB).addCertFromBase64(args[0], "C,,"); return 1;', c.site.ca)
    c.check("Lunera Lock", c.lock_real)
    stand("nach dem Anlegen")
    if a.anlegen:
        try:
            c.m.cmd("Marionette:Quit", {"flags": ["eAttemptQuit"]})
        except Exception:
            pass
        c.proc.wait(40)
    else:
        c.check("Neustart", c.restart)
finally:
    c.stop()
    c.site.close()
sys.exit(0 if all(r[1] for r in c.rows) else 1)
