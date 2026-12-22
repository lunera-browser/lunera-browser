"""Reiht den Lauf ein, sobald keine Mac-Pruefung auf denselben Rechnertyp wartet; wiederholt bei Rechnermangel."""
import json, os, subprocess, sys, time, urllib.request
os.chdir(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
API, TYP = "https://api.github.com/repos/lunera-browser/lunera-browser/actions/runs", "macos-26-intel"

def get(u):
    for _ in range(20):
        try: return json.load(urllib.request.urlopen(u, timeout=20))
        except Exception as e: print("Abruf:", e, flush=True); time.sleep(180)
    sys.exit("GitHub nicht erreichbar")

def git(*a): return subprocess.run(["git", *a], check=True, capture_output=True, text=True, env={**os.environ, "GIT_TERMINAL_PROMPT": "0"}).stdout.strip()

def vortritt():
    offen = [r for r in get(API + "?branch=mac-build&per_page=10")["workflow_runs"] if r["status"] != "completed"]
    return any(j["status"] == "queued" and TYP in j["labels"] for r in offen for j in get(r["jobs_url"])["jobs"])

for n in range(1, 13):
    while vortritt(): time.sleep(200)
    git("commit", "-q", "--allow-empty", "-m", f"Lauf {n}")
    git("push", "-q", "github", "ios-build:refs/heads/ios-build")
    sha = git("rev-parse", "HEAD"); print("Anlauf", n, sha[:7], time.strftime("%H:%M"), flush=True)
    time.sleep(60)
    while True:
        runs = get(f"{API}?head_sha={sha}&per_page=1")["workflow_runs"]
        if runs and runs[0]["status"] == "completed": break
        time.sleep(120)
    job = get(runs[0]["jobs_url"])["jobs"][0]
    print(runs[0]["id"], runs[0]["conclusion"], "gestartet" if job["steps"] else "kein Rechner", flush=True)
    if job["steps"]: sys.exit(0)
sys.exit("Zwoelfmal kein Rechner frei")
