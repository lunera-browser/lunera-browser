#!/usr/bin/env python3
"""Clips Bild fuer Bild: die Uhr der Oberflaeche wird angehalten und je Bild weitergestellt, jedes Bild ist ein Bildschirmfoto in voller Pixelzahl.
So haengt das Ergebnis nicht vom Tempo des Rechners ab. Nutzung: aufnehmen(shooter, fenster, name, sekunden, handlung) -> Dauer der Handlung in Sekunden, None wenn es nicht geht."""
import glob, os, shutil, subprocess, sys, tempfile, time

FPS = 60
_schlaf = time.sleep
_ffmpeg = [None]

SETUP = r"""
const w = W();
const T = w.__takt = { jetzt: 0, q: [], id: 2 ** 30, raf: 0, lief: false, lauf: null, alt: new Map() };
T.fenster = () => [w, ...w.gBrowser.visibleTabs.concat(w.gBrowser.selectedTab).filter(t => t.selected || t.splitview && t.splitview == w.gBrowser.selectedTab.splitview)
  .map(t => t.linkedBrowser).filter(b => !b.isRemoteBrowser && b.contentWindow).map(b => b.contentWindow)].filter((x, i, a) => a.indexOf(x) == i);
T.dazu = (f, ms) => { const id = ++T.id; T.q.push({ id, t: T.jetzt + Math.max(0, +ms || 0), f }); return id; };
T.sleep = ms => new Promise(r => T.dazu(r, ms));
T.nimm = win => {
  if (T.alt.has(win)) return;
  const a = { s: win.setTimeout, c: win.clearTimeout, r: win.requestAnimationFrame }; T.alt.set(win, a);
  win.setTimeout = (f, ms, ...x) => typeof f == "function" ? T.dazu(() => f(...x), ms) : a.s.call(win, f, ms);
  win.clearTimeout = id => { if (id > 2 ** 30) T.q = T.q.filter(e => e.id != id); else a.c.call(win, id); };
  win.requestAnimationFrame = f => { T.raf++; return a.r.call(win, f); };
};
T.vor = ms => { for (const x of T.fenster()) { T.nimm(x); x.windowUtils.advanceTimeAndRefresh(ms); } };
T.tick = async ms => {
  T.jetzt += ms; T.lief = false; T.raf = 0;
  for (let n = 0; n < 20; n++) {
    const d = T.q.filter(e => e.t <= T.jetzt + .01).sort((a, b) => a.t - b.t || a.id - b.id);
    if (!d.length) break;
    T.q = T.q.filter(e => !d.includes(e)); T.lief = true;
    for (const e of d) try { e.f(); } catch (x) { Cu.reportError(x); }
    await new Promise(r => Services.tm.dispatchToMainThread(r));
  }
  T.vor(ms);
  if (T.lief) for (let n = 0, s; n < 100 && (s = w.gBrowser._switcher) && s.visibleTab !== s.requestedTab; n++) { await sleep(25); T.vor(0); }
  const an = T.fenster().some(x => x.document.getAnimations().some(a => a.playState == "running" && a.effect?.target?.checkVisibility?.()));
  return { lief: T.lief, an, raf: T.raf, fertig: T.lauf?.fertig || 0 };
};
T.ende = () => {
  for (const [win, a] of T.alt) try { win.setTimeout = a.s; win.clearTimeout = a.c; win.requestAnimationFrame = a.r; win.windowUtils.restoreNormalRefresh(); } catch (x) {}
  for (const e of T.q) w.setTimeout(e.f, Math.max(0, e.t - T.jetzt));
  delete w.__takt;
};
T.vor(0); return 1;
"""


# Homebrew uebersetzt ffmpeg auf macOS 26 mit Intel selbst und braucht dafuer 96 Minuten. Darum das fertige Paket, mit fester Pruefsumme
PAKET = """imageio-ffmpeg==0.8.2 --hash=sha256:f9cbd6416cf0238f0e94167d91b3326b22d4588eeae1fd788c2e7cac9fc0c7c5 --hash=sha256:113f7c0b6ea4bbc67005ddb0d8b63ed27a35b01c13c79ea9c459442f627aa4f3
"""


def _fertig():
    d = os.path.join(tempfile.gettempdir(), "lunera-ffmpeg"); ziel = os.path.join(d, "paket")
    try:
        if not os.path.isdir(ziel):
            os.makedirs(d, exist_ok=True)
            with open(os.path.join(d, "paket.txt"), "w") as f:
                f.write(PAKET)
            r = subprocess.run([sys.executable, "-m", "pip", "install", "-q", "--disable-pip-version-check", "--no-deps", "--only-binary", ":all:", "--require-hashes", "--target", ziel, "-r", f.name],
                               capture_output=True, text=True, timeout=240)
            if r.returncode:
                print("      ffmpeg fehlt: " + r.stderr[-300:], flush=True); return None
        for w, _, n in os.walk(ziel):
            for x in n:
                p = os.path.join(w, x)
                if x.startswith("ffmpeg-") and "binaries" in w:
                    os.chmod(p, 0o755); r = subprocess.run([p, "-version"], capture_output=True, text=True, timeout=60)
                    print("      " + r.stdout.split(chr(10))[0][:80], flush=True)
                    return p if r.returncode == 0 else None
    except (OSError, subprocess.SubprocessError) as e:
        print("      ffmpeg fehlt: %s" % str(e)[:200], flush=True)
    return None


def ffmpeg():
    if _ffmpeg[0] is None:
        p = shutil.which("ffmpeg") or _fertig()
        _ffmpeg[0] = p or ""
    return _ffmpeg[0]


class Uhr:
    """Steht waehrend der Aufnahme an der Stelle von shooter.m: jedes Skript laeuft los, waehrend hier die Bilder entstehen."""

    def __init__(self, m, win, ordner):
        self.m, self.win, self.ordner = m, win, ordner
        self.bilder, self.takte, self.ruhig, self.innen = [], 0, 0, False

    def __getattr__(self, k):
        return getattr(self.m, k)

    def foto(self):
        p = os.path.join(self.ordner, "%05d.png" % len(self.bilder))
        subprocess.run(["screencapture", "-x", "-R%d,%d,%d,%d" % tuple(self.win[k] for k in "xywh"), p], check=True)
        self.bilder.append([p, 0])

    def takt(self):
        self.innen = True
        try:
            r = self.m.run("return W().__takt.tick(args[0]);", 1000 / FPS)
            los = r["lief"] or r["an"] or r["raf"]
            if los:
                self.ruhig = 0; _schlaf(.03); self.foto()
            else:
                # Erstes ruhiges Bild etwas spaeter, dann ist auch die Website fertig gezeichnet; es gilt, bis sich wieder etwas bewegt
                self.ruhig += 1
                if self.ruhig == 1:
                    _schlaf(.35); self.foto()
            self.bilder[-1][1] += 1; self.takte += 1
            return r
        finally:
            self.innen = False

    def schlaf(self, s):
        if self.innen:
            return _schlaf(s)
        for _ in range(max(1, round(s * FPS))):
            self.takt()

    def run(self, body, *args):
        self.m.run("const T = W().__takt; T.lauf = {}; (async (...args) => { const sleep = T.sleep; " + body +
                   "})(...args).then(v => { T.lauf = { fertig: 1, v }; }, e => { T.lauf = { fertig: 1, fehler: String(e) }; }); return 1;", *args)
        for _ in range(60 * FPS):
            if self.takt()["fertig"]:
                break
        else:
            raise RuntimeError("Ablauf endet nicht")
        r = self.m.run("const l = W().__takt.lauf; return [l.fehler ?? null, l.v ?? null];")
        if r[0]:
            raise RuntimeError(r[0])
        return r[1]


# Mauszeiger auf die leere Leiste, damit keine Linkadresse und keine Hervorhebung im Bild ist
ZEIGER = """const w = W(), u = w.windowUtils, y = 18; let x = w.innerWidth - 4;
          // Auf dem Mac liegt rechts aussen der Menueknopf: nach links bis zur ersten leeren Stelle
          for (let p = x; p > 200; p -= 12) if (!w.document.elementFromPoint(p, y)?.closest("toolbarbutton, toolbaritem, button, tab, #urlbar, browser")) { x = p; break; }
          try { if (u.sendMouseEvent) u.sendMouseEvent("mousemove", x, y, 0, 0, 0); else w.synthesizeMouseEvent("mousemove", x, y, { button: 0 }); } catch (e) { return String(e); }
          w.XULBrowserWindow.setOverLink("");"""


def aufnehmen(s, win, name, sekunden, handlung):
    if not ffmpeg():
        print("      ohne ffmpeg, Aufnahme in Echtzeit", flush=True)
        return None
    ordner = os.path.join(s.work, "..", "bilder-" + name); shutil.rmtree(ordner, ignore_errors=True); os.makedirs(ordner)
    m, t0 = s.m, time.time(); u = Uhr(m, win, ordner)
    # Vor SETUP: bei angehaltener Uhr kommt die Mausbewegung nie zurueck
    m.run(ZEIGER + " await sleep(400); return 1;")
    m.run(SETUP)
    try:
        _schlaf(.5); u.foto(); u.bilder[0][1] = 1
        s.m, time.sleep = u, u.schlaf
        handlung()
    finally:
        s.m, time.sleep = m, _schlaf
        m.run("W().__takt?.ende(); await sleep(500); return 1;")
    dauer = u.takte / FPS
    ende = os.path.join(s.out, "roh", "%s%s.%d.mp4" % (name, s.suffix, sekunden)) if name.startswith("film-") else os.path.join(s.out, name + s.suffix + "-master.mp4")
    os.makedirs(os.path.dirname(ende), exist_ok=True)
    liste = os.path.join(ordner, "liste.txt")
    with open(liste, "w") as f:
        for p, n in u.bilder:
            if n:
                f.write("file '%s'\nduration %.6f\n" % (os.path.abspath(p), n / FPS))
        f.write("file '%s'\n" % os.path.abspath(u.bilder[-1][0]))
    r = subprocess.run([ffmpeg(), "-y", "-loglevel", "error", "-f", "concat", "-safe", "0", "-i", liste, "-an", "-vf",
                        "fps=%d,tpad=stop_mode=clone:stop_duration=%d,trim=end_frame=%d,scale=out_color_matrix=bt709:out_range=tv,format=yuv420p" % (FPS, sekunden, sekunden * FPS),
                        "-c:v", "libx264", "-preset", "medium", "-crf", "8", "-color_primaries", "bt709", "-color_trc", "iec61966-2-1", "-colorspace", "bt709",
                        "-movflags", "+faststart", ende], capture_output=True, text=True)
    if r.returncode:
        raise RuntimeError("ffmpeg: " + r.stderr[-300:])
    shutil.copy(u.bilder[0][0], os.path.join(s.out, name + s.suffix + "-standbild.png"))
    print("      Einzelbilder: %d Fotos fuer %d Bilder, %.0f s Arbeit, %.1f MB" % (len(u.bilder), u.takte, time.time() - t0, os.path.getsize(ende) / 1e6), flush=True)
    shutil.rmtree(ordner, ignore_errors=True)
    return dauer
