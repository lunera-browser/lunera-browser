"""Standardordner von Lunera Lock pruefen: ohne LUMEN_DATA_ROOT, mit eigenem HOME, einmal mit XDG_DATA_HOME."""
import json, os, secrets, shutil, subprocess, sys
from screenshots import Marionette, free_port

ACC = 'const { LumenAccounts: A } = ChromeUtils.importESModule("chrome://browser/content/LumenAccounts.sys.mjs");'


def case(binary, home, xdg):
    shutil.rmtree(home, ignore_errors=True)
    os.makedirs(os.path.join(home, "profil"))
    port = free_port()
    with open(os.path.join(home, "profil", "user.js"), "w") as f:
        f.write('user_pref("marionette.port", %d);\nuser_pref("lumen.onboarded", true);\n' % port)
    env = {k: v for k, v in os.environ.items() if k not in ("LUMEN_DATA_ROOT", "XDG_DATA_HOME")}
    env.update(HOME=home, MOZ_CRASHREPORTER_DISABLE="1")
    if xdg:
        env["XDG_DATA_HOME"] = xdg
    p = subprocess.Popen([binary, "-profile", os.path.join(home, "profil"), "-no-remote", "-new-instance", "-marionette", "-remote-allow-system-access"],
                         env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    m = None
    try:
        m = Marionette(port, p)
        st = m.run(ACC + 'A.init(); await A.createLocalAccount({ username: "demo-konto", password: args[0] }); await A.lock(); await A.unlock(args[0]); return A.state();', "Test-" + secrets.token_urlsafe(18))
    finally:
        if m:
            m.quit()
        try:
            p.wait(20)
        except subprocess.TimeoutExpired:
            p.kill()
    hits = ["%s %o" % (os.path.relpath(os.path.join(d, f), home), os.stat(os.path.join(d, f)).st_mode & 0o777)
            for root in [home] + ([os.path.expanduser("~/Library/Application Support/Lunera/Lock")] if sys.platform == "darwin" else []) for d, _, fs in os.walk(root) if not d.startswith(os.path.join(home, "profil")) for f in fs if f.startswith(("lumen-data", "active-session", "key-store"))]
    print("XDG" if xdg else "Standard", st.get("signedIn"), st.get("locked"), hits, flush=True)


b, work = sys.argv[1], os.path.abspath(sys.argv[2])
case(b, os.path.join(work, "a"), "")
if sys.platform == "linux":
    case(b, os.path.join(work, "b"), os.path.join(work, "b", "eigene-daten"))
