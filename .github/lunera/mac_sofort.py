#!/usr/bin/env python3
"""Frisches Profil, Konto anlegen, sofort sperren. Je Runde ein neues Demo-Profil; danach das erste Sperren per Klick mit einem Eintrag.
mac_sofort.py --bin <lumen> --out <ordner> --work <ordner> [--mal 6]. Schreibt keine Passwoerter oder Eintraege."""
import argparse, json, os, sys, time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from screenshots import Shooter  # noqa: E402
from verify import Check  # noqa: E402
from mac_sperren import MELDUNG, SEITE, mitte  # noqa: E402

p = argparse.ArgumentParser()
for x in ("bin", "out", "work"):
    p.add_argument("--" + x, required=True)
p.add_argument("--mal", type=int, default=6)
a = p.parse_args(); aus, ort = a.out, a.work

SOFORT = """const d = settingsDoc(), q = s => [...d.querySelectorAll("button")].find(b => new RegExp(s).test(b.textContent.trim()) && b.getClientRects().length);
  q("^(Neues Konto|Konto erstellen|New account|Create account)")?.click(); await sleep(800);
  const f = [...d.querySelectorAll(".lumen-acc-form")].pop(), i = [...f.querySelectorAll("input")];
  for (const [k, v] of ["demo-konto", args[0], args[0]].entries()) { i[k].value = v; i[k].dispatchEvent(new d.defaultView.Event("input", { bubbles: true })); }
  i[3].checked = true; const { LumenAccounts: A } = ChromeUtils.importESModule("chrome://browser/content/LumenAccounts.sys.mjs");
  const a0 = performance.now(); q("^(Konto erstellen|Create account)$").click();
  while (!A.state().signedIn && performance.now() - a0 < 30000) await sleep(5);
  if (!A.state().signedIn) return ["kein Konto"];
  const t = performance.now(), an = Math.round(t - a0); const l = A.lock(); let fertig = null; Promise.resolve(l).then(() => { fertig = Math.round(performance.now() - t); }, () => { fertig = -1; });
  while (!A.state().locked && performance.now() - t < 20000) await sleep(5);
  const zu = Math.round(performance.now() - t); for (let n = 0; n < 200 && fertig === null; n++) await sleep(50);
  await sleep(1500); return [an, zu, fertig, A.state().locked];"""

sofort, klick, gut = [], [], True
for runde in range(a.mal):
    a.lang, a.scheme, a.only = "en", "light", ""
    a.out, a.work = os.path.join(aus, str(runde + 1)), "%s-%d" % (ort, runde + 1)
    c = Check(a)
    try:
        Shooter.start(c)
        if runde % 2 == 0:
            pw = "Test-" + os.urandom(12).hex()
            c.tab("chrome://browser/content/lumen/altui/settings.html#konto", 3500)
            r = c.m.run(SOFORT, pw)
            print("MESSUNG Runde %d, Konto anlegen und sofort sperren: [Anlegen, bis gesperrt, lock() fertig, gesperrt] %s" % (runde + 1, json.dumps(r)), flush=True)
            gut &= len(r) == 4 and r[3] is True; sofort += r[1:2]
        else:
            c.m.run('Cc["@mozilla.org/security/x509certdb;1"].getService(Ci.nsIX509CertDB).addCertFromBase64(args[0], "C,,"); return 1;', c.site.ca)
            ok, text = c.lock_real()
            print("MESSUNG Runde %d, Konto, Eintrag, erstes Sperren per Klick: %s" % (runde + 1, text), flush=True)
            c.lock_page(); time.sleep(3); z = c.js(SEITE, c.pw)
            print("MESSUNG Runde %d, zweites Sperren per Klick: %s" % (runde + 1, json.dumps(z)), flush=True)
            gut &= bool(ok) and isinstance(z, list) and z[1]; klick += z[:1] if isinstance(z, list) else []
        for z in c.m.run(MELDUNG):
            print("KONSOLE Runde %d: %s" % (runde + 1, z), flush=True)
    except Exception as e:
        gut = False
        print("FEHLER Runde %d: %s" % (runde + 1, (str(e).splitlines() or [repr(e)])[0][:200]), flush=True)
    finally:
        c.stop(); c.site.close()
print("ERGEBNIS sofort sperren: %s ms, Mitte %s, laengste %s" % (sofort, mitte(sofort), max(sofort, default=None)), flush=True)
sys.exit(0 if gut and len(sofort) == (a.mal + 1) // 2 else 1)
