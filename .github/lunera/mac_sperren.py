#!/usr/bin/env python3
"""Wie lange dauert das Sperren des Vaults? Alt und neu abwechselnd auf demselben Rechner, je Durchgang ein frisches Demo-Profil.
mac_sperren.py --alt <lumen> --bin <lumen> --out <ordner> --work <ordner> [--mal 6]. Schreibt keine Passwoerter oder Eintraege."""
import argparse, json, os, sys, time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from screenshots import Shooter  # noqa: E402
from verify import Check  # noqa: E402

MELDUNG = """return Cc["@mozilla.org/consoleAPI-storage;1"].getService(Ci.nsIConsoleAPIStorage).getEvents().map(e => [...(e.arguments || [])].map(x => String(x?.message || x?.name || x)).join(" ")).filter(t => t.includes("Lunera Konto") || t.includes("Schluesselbund")).map(t => t.slice(0, 200));"""
DIREKT = """const [pw] = args; if (A.state().locked) await A.unlock(pw); await sleep(2500); if (A.state().locked) return "nicht entsperrt";
  const t = performance.now(); await A.lock(); return [Math.round(performance.now() - t), A.state().locked];"""
SEITE = """const done = arguments[arguments.length - 1], [pw] = arguments; (async () => {
  const s = ms => new Promise(r => setTimeout(r, ms)), da = () => document.querySelector("[data-item]"), b = t => [...document.querySelectorAll("button")].find(x => t.test((x.title || x.textContent).trim()));
  for (let n = 0; n < 60 && !da() && !document.querySelector("input[type=password]"); n++) await s(200);
  if (!da()) { const i = document.querySelector("input[type=password]"); i.value = pw; i.dispatchEvent(new Event("input", { bubbles: true })); i.form ? i.form.requestSubmit() : b(/^(Entsperren|Unlock)$/).click(); for (let n = 0; n < 100 && !da(); n++) await s(200); }
  if (!da()) return "nicht entsperrt"; await s(2500);
  const t = performance.now(); b(/^(Sperren|Lock)$/).click(); while (da() && performance.now() - t < 20000) await s(20);
  const ms = Math.round(performance.now() - t); await s(1500); return [ms, !da()]; })().then(done, e => done("Fehler " + e));"""


def mitte(z):
    z = sorted(z); return z[len(z) // 2] if z else None


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    for x in ("alt", "bin", "out", "work"):
        p.add_argument("--" + x, required=True)
    p.add_argument("--mal", type=int, default=6)
    a = p.parse_args(); aus, ort = a.out, a.work
    ZEIT = {"alt": a.alt, "neu": a.bin}
    alle, fremd = {}, None
    for runde, art in enumerate(("alt", "neu", "alt", "neu")):
        a.bin, a.lang, a.scheme, a.only = ZEIT[art], "en", "light", ""
        a.out, a.work = os.path.join(aus, "%d-%s" % (runde + 1, art)), "%s-%d" % (ort, runde + 1)
        c = Check(a)
        try:
            Shooter.start(c)
            c.m.run('Cc["@mozilla.org/security/x509certdb;1"].getService(Ci.nsIX509CertDB).addCertFromBase64(args[0], "C,,"); return 1;', c.site.ca)
            c.check("Konto und Eintrag anlegen", c.lock_real)
            d = [c.m.run(c.ACC + DIREKT, c.pw) for _ in range(a.mal)]
            c.lock_page(); time.sleep(3); s = [c.js(SEITE, c.pw) for _ in range(a.mal)]; c.close()
            print("MESSUNG Durchgang %d, %s: lock() %s | Klick bis leere Liste %s [ms, gesperrt]" % (runde + 1, art, json.dumps(d), json.dumps(s)), flush=True)
            for n, w in (("lock()", d), ("Klick", s)):
                alle.setdefault((n, art), []).extend(x[0] for x in w if isinstance(x, list) and x[1])
            name = next((os.path.join(o, "key-store.names") for o, _, n in os.walk(os.path.join(a.work, "daten")) if "key-store.names" in n), "")
            if runde == 3 and fremd:
                # Schluesselbund haengt: offener Zugriff auf den Eintrag der anderen Fassung, dann sperren
                c.lock_page(); time.sleep(3)
                c.js(SEITE.split("const t = performance.now()")[0] + 'return "offen"; })().then(done, e => done("Fehler " + e));', c.pw)
                r = c.m.run("""globalThis.__haengt = "offen"; Cc["@mozilla.org/security/oskeystore;1"].getService(Ci.nsIOSKeyStore).asyncSecretAvailable(args[0]).then(x => { __haengt = "Antwort " + x; }, () => { __haengt = "Ablehnung"; }); await sleep(3000); return globalThis.__haengt;""", fremd)
                z = c.js(SEITE, c.pw); c.close()
                print("MESSUNG Schluesselbund haengt (Zugriff %s), %s: Klick bis leere Liste %s" % (r, art, json.dumps(z)), flush=True)
            if art == "alt" and name:
                fremd = next(iter(json.load(open(name, encoding="utf-8")).get("own", {}).values()), None)
            for z in c.m.run(MELDUNG):
                print("KONSOLE %s: %s" % (art, z), flush=True)
        except Exception as e:
            print("FEHLER Durchgang %d, %s: %s" % (runde + 1, art, (str(e).splitlines() or [repr(e)])[0][:200]), flush=True)
        finally:
            c.stop(); c.site.close()
    for (n, art), z in sorted(alle.items()):
        print("ERGEBNIS %s %s: %d Messungen, Mitte %s ms, laengste %s ms" % (n, art, len(z), mitte(z), max(z, default=None)), flush=True)
    sys.exit(0 if len(alle) == 4 and all(len(z) == 2 * a.mal for z in alle.values()) else 1)
