"""Gegenproben am blockierten Schluesselbund, aufgerufen von mac_update.py (LUNERA_BLOCKIERT=1).
Immer frische Profile ohne Konto: haengt das Beenden auch ohne Vault? Es werden nur Zustaende gedruckt, nie Inhalte."""
import os
import re
import subprocess
import time

from screenshots import Shooter

GRENZE = 25
SEITE = "https://www.wikipedia.org/"


def probe():
    """Antwortet macOS ausserhalb von Lunera? Gesucht wird ein Name, den es nicht gibt."""
    t = time.time()
    try:
        r = subprocess.run(["/usr/bin/security", "find-generic-password", "-a", "lunera-gibt-es-nicht"], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=10)
        return "antwortet (Code %s, %.1f s)" % (r.returncode, time.time() - t)
    except subprocess.TimeoutExpired:
        return "antwortet nicht in 10 s"


def stapel(c, name):
    ziel = os.path.join(c.work, "stapel.txt")
    try:
        subprocess.run(["/usr/bin/sample", str(c.proc.pid), "2", "-file", ziel], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60)
        text = open(ziel, encoding="utf-8", errors="replace").read()
    except (OSError, subprocess.SubprocessError) as e:
        print("HINWEIS kein Stapel: %s" % str(e)[:100], flush=True)
        return
    faeden = re.split(r"\n(?= {4}\d+ Thread_)", text.split("Call graph:")[-1].split("Total number in stack")[0])[1:]
    koepfe = [f.splitlines()[0].strip() for f in faeden]
    print("FAEDEN %s: %s" % (name, " | ".join(re.sub(r"^\d+ Thread_\w+:? *", "", k) or "ohne Namen" for k in koepfe)), flush=True)
    print("FADEN-DA %s: Socket Thread %s, SSL Cert %s" % (name, any("Socket Thread" in k for k in koepfe), any("SSL Cert" in k for k in koepfe)), flush=True)
    # Ein eigener Eintrag wird entschluesselt gelesen (SecKeychainItemCopyContent), Zertifikate nur gesucht (SecItemCopyMatching)
    for k, f in zip(koepfe, faeden):
        if re.search(r"\bSec[A-Z]\w+|ucsp_client", f):
            print("URSACHE %s: Faden %s: Eintrag lesen %s, Suche %s, wartet auf macOS %s, wartet auf Sperre %s" % (name, re.sub(r"^\d+ Thread_\w+:? *", "", k) or "ohne Namen",
                "SecKeychainItemCopyContent" in f, "SecItemCopyMatching" in f, "ucsp_client" in f, bool(re.search(r"mutex.*wait|psynch_mutexwait|ulock_wait", f))), flush=True)
    for n, f in enumerate(faeden):
        if n == 0 or re.search(r"Socket Thread|SSL Cert", koepfe[n]) or re.search(r"osclientcerts|\bSec[A-Z]\w+", f):
            for z in f.splitlines()[:400]:
                print("STAPEL %s %s" % (name, re.sub(r"\s+", " ", z).strip(" +!:|")[:170]), flush=True)


def beenden(c, name):
    try:
        c.m.cmd("Marionette:Quit", {"flags": ["eAttemptQuit"]})
    except Exception:
        pass
    t = time.time()
    try:
        code = c.proc.wait(GRENZE)
        return True, "beendet nach %.1f s, Code %s" % (time.time() - t, code)
    except subprocess.TimeoutExpired:
        stapel(c, name)
        c.proc.kill()
        c.proc.wait(20)
        return False, "HAENGT, nach %d s noch da" % GRENZE


def lauf(c, neu, alt):
    basis, vorgaben, nr = c.work, dict(c.extra_prefs), [0]
    zahl = {}

    def frisch(name, programm, prefs=None, fremd=None):
        nr[0] += 1
        c.a.bin, c.work, c.extra_prefs = programm, "%s-blockiert-%d" % (basis, nr[0]), dict(vorgaben, **(prefs or {}))
        kopf = "%02d %s" % (nr[0], name)
        try:
            Shooter.start(c)
            if fremd:
                r = c.m.run("""if (!args[0]) { const { ctypes } = ChromeUtils.importESModule("resource://gre/modules/ctypes.sys.mjs");
                    ctypes.open("/System/Library/Frameworks/Security.framework/Security").declare("SecKeychainSetUserInteractionAllowed", ctypes.default_abi, ctypes.int32_t, ctypes.unsigned_char)(0); }
                  let zurueck = "offen"; const t = Date.now();
                  Cc["@mozilla.org/security/oskeystore;1"].getService(Ci.nsIOSKeyStore).asyncSecretAvailable("Lunera Vault").then(x => { zurueck = "Antwort " + x + " nach " + (Date.now() - t) + " ms"; }, e => { zurueck = "Ablehnung " + (e?.name || e) + " nach " + (Date.now() - t) + " ms"; });
                  await sleep(8000); return zurueck;""", fremd == "an")
                print("FREMD %s: Rueckfragen %s, Zugriff %s" % (kopf, fremd, r), flush=True)
            else:
                r = c.m.run("""const g = W().gBrowser, t0 = Date.now(), t = g.addTab(args[0], { triggeringPrincipal: SYS }); g.selectedTab = t;
                  let da = false; while (Date.now() - t0 < 15000 && !da) { await sleep(200); da = !t.hasAttribute("busy") && t.linkedBrowser.currentURI.spec.startsWith("https:") && /wikipedia/i.test(t.label); }
                  let offen = "?"; try { offen = Cc["@mozilla.org/security/certstorage;1"].getService(Ci.nsICertStorage).getRemainingOperationCount(); } catch (e) { offen = "Fehler " + (e?.name || e); }
                  return [da, Date.now() - t0, offen, Services.prefs.getBoolPref("security.enterprise_roots.enabled", false), Services.prefs.getIntPref("toolkit.shutdown.fastShutdownStage", -1)];""", SEITE)
                print("SEITE %s: geladen %s nach %s ms, certstorage offen %s, enterprise_roots %s, Stufe %s" % (kopf, *r), flush=True)
            gut, text = beenden(c, kopf)
        except Exception as e:
            gut, text = None, "FEHLER %s" % (str(e).splitlines() or [repr(e)])[0][:160]
            if c.proc and c.proc.poll() is None:
                c.proc.kill()
                c.proc.wait(20)
        print("GEGENPROBE %s: %s; Schluesselbund %s" % (kopf, text, probe()), flush=True)
        if not fremd:
            zahl.setdefault(name, []).append({True: "beendet", False: "haengt", None: "Fehler"}[gut])
        return gut

    print("Schluesselbund vorher: %s" % probe(), flush=True)
    frisch("0.9.5 vorher", neu)
    frisch("0.9.4 vorher", alt)
    frisch("fremder Zugriff ohne Rueckfragen", neu, fremd="aus")
    frisch("0.9.5 nach Zugriff ohne Rueckfragen", neu)
    blockiert = False
    for _ in range(4):
        frisch("fremder Zugriff mit Rueckfragen", neu, fremd="an")
        if frisch("0.9.5 nach Zugriff mit Rueckfragen", neu) is False:
            blockiert = True
            break
    print("BLOCKIERT %s" % blockiert, flush=True)
    aus = {"security.enterprise_roots.enabled": False}
    for _ in range(3):
        frisch("a 0.9.5 ohne Konto", neu)
        frisch("b 0.9.4 ohne Konto", alt)
        frisch("c 0.9.5 ohne Konto, enterprise_roots aus", neu, aus)
    for n, z in zahl.items():
        print("ERGEBNIS %s: %s" % (n, ", ".join(z)), flush=True)
    return blockiert
