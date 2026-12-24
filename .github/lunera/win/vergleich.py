"""Vergleicht zwei entpackte Installer und startet den Browser aus dem zweiten. Aufruf: vergleich.py <alt> <neu> <bericht>"""
import hashlib
import json
import os
import socket
import subprocess
import sys
import tempfile
import time
import zipfile

ALT, NEU, BERICHT = sys.argv[1:4]
VAULT = "core/Lunera Vault.exe"
zeilen, fehler = [], []


def sag(titel, text, art="notice"):
    zeilen.append(f"{titel}: {text}")
    print(f"::{art} title={titel}::" + text.replace("%", "%25").replace("\n", "%0A"), flush=True)


def dateien(wurzel):
    return {
        os.path.relpath(os.path.join(o, f), wurzel).replace("\\", "/"): os.path.join(o, f)
        for o, _, n in os.walk(wurzel)
        for f in n
    }


def summe(daten):
    return hashlib.sha256(daten).hexdigest()


def inhalt(pfad):
    with zipfile.ZipFile(pfad) as z:
        return {e.filename: summe(z.read(e)) for e in z.infolist()}


a, n = dateien(ALT), dateien(NEU)
fehlt, dazu = sorted(set(a) - set(n)), sorted(set(n) - set(a))
sag("Dateiliste", f"veröffentlicht {len(a)}, GitHub {len(n)}, fehlt: {fehlt or 'nichts'}, zusätzlich: {dazu or 'nichts'}")
if [f for f in fehlt if f != VAULT] or dazu:
    fehler.append("Dateiliste")
gleich, anders = [], []
for f in sorted(set(a) & set(n)):
    with open(a[f], "rb") as x, open(n[f], "rb") as y:
        (gleich if summe(x.read()) == summe(y.read()) else anders).append(f)
sag("Bytegleich", f"{len(gleich)} gleich, {len(anders)} verschieden\n" + "\n".join(
    f"{f}: {os.path.getsize(a[f])} -> {os.path.getsize(n[f])}" for f in anders))
for f in ("core/omni.ja", "core/browser/omni.ja"):
    x, y = inhalt(a[f]), inhalt(n[f])
    v = sorted(k for k in set(x) & set(y) if x[k] != y[k])
    ab = sorted(set(x) ^ set(y))
    sag(f, f"{len(x)} und {len(y)} Einträge, nur auf einer Seite {len(ab)}, anderer Inhalt {len(v)}\n" + "\n".join((ab + v)[:40]))
    if ab:
        fehler.append(f)


class Marionette:
    def __init__(self, port):
        self.s = socket.create_connection(("127.0.0.1", port), 5)
        self.s.settimeout(60)
        self.n = 0
        self.lies()

    def lies(self):
        k = b""
        while not k.endswith(b":"):
            z = self.s.recv(1)
            if not z:
                raise ConnectionError("Verbindung beendet")
            k += z
        d = b""
        while len(d) < int(k[:-1]):
            d += self.s.recv(int(k[:-1]) - len(d))
        return json.loads(d)

    def ruf(self, name, **p):
        self.n += 1
        m = json.dumps([0, self.n, name, p]).encode()
        self.s.sendall(str(len(m)).encode() + b":" + m)
        _, _, err, erg = self.lies()
        if err:
            raise RuntimeError(err)
        return erg


arbeit = tempfile.mkdtemp(prefix="lunera-start-")
profil = os.path.join(arbeit, "profil")
os.mkdir(profil)
with socket.socket() as s:
    s.bind(("127.0.0.1", 0))
    port = s.getsockname()[1]
with open(os.path.join(profil, "user.js"), "w") as fh:
    fh.write(f'user_pref("marionette.port", {port});\nuser_pref("app.update.disabledForTesting", true);\n')
env = dict(os.environ, LUMEN_DATA_ROOT=os.path.join(arbeit, "daten"), MOZ_CRASHREPORTER_DISABLE="1")
p = subprocess.Popen(
    [os.path.abspath(n["core/lumen.exe"]), "-headless", "-no-remote", "-profile", profil, "-marionette", "-remote-allow-system-access"], env=env)
try:
    t = time.time()
    while True:
        try:
            m = Marionette(port)
            break
        except OSError:
            if time.time() - t > 90 or p.poll() is not None:
                raise RuntimeError(f"Browser antwortet nicht, Rückgabe {p.poll()}")
            time.sleep(1)
    dauer = time.time() - t
    m.ruf("WebDriver:NewSession", capabilities={})
    m.ruf("WebDriver:Navigate", url="data:text/html,<title>Probe</title><p id=x>ok")
    titel = m.ruf("WebDriver:GetTitle")["value"]
    m.ruf("Marionette:SetContext", value="chrome")
    w = m.ruf("WebDriver:ExecuteScript", args=[], script="""
      return {lunera: Services.prefs.getStringPref("lunera.version"), gecko: Services.appinfo.version, bau: Services.appinfo.appBuildID,
              fenster: location.href, addons: Services.prefs.getStringPref("extensions.webextensions.uuids", "{}")};""")["value"]
    w["addons"] = sorted(json.loads(w["addons"]))
    sag("Start", f"nach {dauer:.0f} s, Seite '{titel}', {json.dumps(w, ensure_ascii=False)}")
    if w["lunera"] != "0.9.3" or titel != "Probe":
        fehler.append("Version oder Seite")
    m.ruf("Marionette:Quit", flags=["eForceQuit"])
    sag("Beenden", f"Rückgabe {p.wait(60)}")
except Exception as e:
    fehler.append(f"Start: {e}")
finally:
    if p.poll() is None:
        p.kill()
if fehler:
    sag("Abweichung", "; ".join(fehler), "error")
with open(BERICHT, "w", encoding="utf-8") as fh:
    fh.write("\n".join(zeilen) + "\n")
sys.exit(bool(fehler))
