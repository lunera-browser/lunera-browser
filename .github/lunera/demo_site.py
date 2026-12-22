"""Eigene Demo-Seiten unter *.example.org auf einem lokalen HTTPS-Server mit Wegwerf-Zertifikat."""
import base64
import http.server
import os
import socket
import socketserver
import ssl
import subprocess
import threading


ICONS = {
    "wave": '<path d="M3 9c3-3 6-3 9 0s6 3 9 0M3 15c3-3 6-3 9 0s6 3 9 0"/>',
    "bread": '<path d="M5 11a4 4 0 0 1 3-6h8a4 4 0 0 1 3 6v8H5z"/><path d="M10 9v3M14 9v3"/>',
    "leaf": '<path d="M5 19c0-9 5-14 14-14 0 9-5 14-14 14z"/><path d="M5 19l8-8"/>',
    "train": '<rect x="6" y="4" width="12" height="12" rx="3"/><path d="M6 11h12M8 20l2-4M16 20l-2-4"/>',
    "map": '<path d="M4 6l5-2 6 2 5-2v14l-5 2-6-2-5 2z"/><path d="M9 4v14M15 6v14"/>',
    "list": '<path d="M9 6h11M9 12h11M9 18h11M4 6h1M4 12h1M4 18h1"/>',
    "board": '<rect x="4" y="4" width="16" height="16" rx="2"/><path d="M10 4v16M16 4v10"/>',
    "note": '<path d="M6 3h9l4 4v14H6z"/><path d="M9 12h7M9 16h5"/>',
    "book": '<path d="M12 6c-2-2-5-2-8-2v14c3 0 6 0 8 2 2-2 5-2 8-2V4c-3 0-6 0-8 2zM12 6v14"/>',
    "cart": '<path d="M3 4h3l2 11h10l2-8H7"/><circle cx="9" cy="19" r="1"/><circle cx="17" cy="19" r="1"/>',
    "drop": '<path d="M12 3c4 5 6 8 6 11a6 6 0 0 1-12 0c0-3 2-6 6-11z"/>',
}

# host: (Symbol, Titel en, Titel de, Absaetze en, Absaetze de)
PAGES = {
    "journal.example.org": ("wave", "The sea in winter", "Das Meer im Winter", [
        "In January the beach belongs to the wind. The ice cream stands are shuttered, the boats lie upside down on their trestles, and the only footprints are your own. The water looks heavier than in summer, almost like slate.",
        "# A different sound",
        "Cold air carries sound differently. On calm mornings, when a layer of cold air rests on the water, you can hear waves breaking far down the coast as if they were next to you. In summer that same sound would rise and be lost.",
        "Then there are the pebbles. Winter storms pull the sand away and leave the stones exposed. Each retreating wave rolls them over one another, and the whole shore begins to hiss.",
        "# What to bring",
        "Take a thermos, a second pair of gloves and more time than you think you need. Walk with the wind at your back on the way home, not on the way out. And stop now and then. The best part of the winter sea is that nobody is waiting for you to move on.",
    ], [
        "Im Januar gehört der Strand dem Wind. Die Eisbuden sind verrammelt, die Boote liegen kieloben auf ihren Böcken, und die einzigen Fußspuren sind die eigenen. Das Wasser wirkt schwerer als im Sommer, fast wie Schiefer.",
        "# Ein anderer Klang",
        "Kalte Luft trägt den Schall anders. An stillen Morgen, wenn eine kalte Luftschicht auf dem Wasser liegt, hört man die Brandung weit die Küste hinunter, als wäre sie nebenan. Im Sommer steigt derselbe Klang nach oben und geht verloren.",
        "Dazu kommen die Kiesel. Winterstürme ziehen den Sand ab und legen die Steine frei. Jede zurücklaufende Welle rollt sie übereinander, und das ganze Ufer beginnt zu rauschen.",
        "# Was mitkommt",
        "Eine Thermoskanne, ein zweites Paar Handschuhe und mehr Zeit, als man zu brauchen glaubt. Den Wind hebt man sich für den Rückweg als Rückenwind auf. Und ab und zu bleibt man stehen. Das Schönste am Wintermeer ist, dass niemand darauf wartet, dass man weitergeht.",
    ]),
    "bread.example.org": ("bread", "Bread from a cast iron pot", "Brot aus dem Gusseisentopf", [
        "Four ingredients, one night of patience and a very hot pot. The dough needs almost no kneading, because time does the work.",
        "# Overnight", "Mix flour, water, salt and a pinch of yeast. Cover the bowl and leave it on the counter until morning."], [
        "Vier Zutaten, eine Nacht Geduld und ein sehr heißer Topf. Der Teig muss kaum geknetet werden, die Arbeit übernimmt die Zeit.",
        "# Über Nacht", "Mehl, Wasser, Salz und eine Prise Hefe verrühren. Schüssel abdecken und bis zum Morgen stehen lassen."]),
    "garden.example.org": ("leaf", "Garden calendar", "Gartenkalender", [
        "What can be sown now, what still needs to wait, and which beds deserve a rest.",
        "# This month", "Order seeds, sharpen tools, and check stored apples once a week."], [
        "Was jetzt in die Erde darf, was noch warten muss und welche Beete eine Pause verdienen.",
        "# Diesen Monat", "Saatgut bestellen, Werkzeug schärfen und die eingelagerten Äpfel einmal pro Woche durchsehen."]),
    "nighttrains.example.org": ("train", "Night train routes", "Nachtzüge im Überblick", [
        "Fall asleep in one country, wake up in another. An overview of the lines that still run through the night.",
        "# Before booking", "Couchettes sell out first. Bring earplugs and something for breakfast."], [
        "In einem Land einschlafen, im nächsten aufwachen. Eine Übersicht der Linien, die noch durch die Nacht fahren.",
        "# Vor dem Buchen", "Liegewagen sind zuerst ausgebucht. Ohrstöpsel und etwas fürs Frühstück mitnehmen."]),
    "coastpath.example.org": ("map", "Coast path in five days", "Küstenpfad in fünf Tagen", [
        "Seventy kilometres between two lighthouses, split into five easy stages.",
        "# Stage one", "From the harbour along the dunes, with the ferry as a shortcut."], [
        "Siebzig Kilometer zwischen zwei Leuchttürmen, verteilt auf fünf leichte Etappen.",
        "# Erste Etappe", "Vom Hafen an den Dünen entlang, die Fähre dient als Abkürzung."]),
    "packing.example.org": ("list", "Packing list", "Packliste", [
        "Everything that fits into one backpack, and what can stay at home.",
        "# Always", "Rain jacket, water bottle, charger, a book."], [
        "Alles, was in einen Rucksack passt, und was zu Hause bleiben kann.",
        "# Immer dabei", "Regenjacke, Wasserflasche, Ladegerät, ein Buch."]),
    "board.example.org": ("board", "Project board", "Projekttafel", [
        "Open, in progress, done. Three columns are enough for most projects.",
        "# This week", "Finish the draft, collect feedback, plan the next step."], [
        "Offen, in Arbeit, fertig. Drei Spalten reichen für die meisten Projekte.",
        "# Diese Woche", "Entwurf abschließen, Rückmeldungen sammeln, nächsten Schritt planen."]),
    "minutes.example.org": ("note", "Meeting notes", "Besprechungsnotizen", [
        "Short notes keep everyone informed, including those who could not attend.",
        "# Decisions", "The new layout goes live in spring. The archive stays as it is."], [
        "Kurze Notizen halten alle auf dem Laufenden, auch die, die nicht dabei waren.",
        "# Beschlüsse", "Das neue Layout startet im Frühjahr. Das Archiv bleibt, wie es ist."]),
    "reading.example.org": ("book", "Reading list", "Leseliste", [
        "Saved for a quiet evening: long texts, short stories and one very old atlas.",
        "# Up next", "Three essays about light, one about silence."], [
        "Aufgehoben für einen ruhigen Abend: lange Texte, kurze Geschichten und ein sehr alter Atlas.",
        "# Als Nächstes", "Drei Essays über Licht, einer über Stille."]),
}
LOGIN = "library.example.org"
SERVICES = {LOGIN: "book", "market.example.org": "cart", "water.example.org": "drop", **{h: p[0] for h, p in PAGES.items()}}
HOSTS = sorted(SERVICES)

CSS = """
:root{color-scheme:light dark;--bg:#fbfbfa;--t:#1d2329;--t2:#55606b;--l:#d9dde1;--f:#fff;--a:#2f5d86}
@media(prefers-color-scheme:dark){:root{--bg:#15191d;--t:#e8ebee;--t2:#a3adb7;--l:#2d343b;--f:#1d2328;--a:#8db8dc}}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--t);font:18px/1.7 Georgia,serif}
header{max-width:680px;margin:0 auto;padding:44px 24px 0;display:flex;gap:10px;align-items:center;color:var(--t2);font:14px/1.4 system-ui,sans-serif}
svg{width:22px;height:22px;fill:none;stroke:currentColor;stroke-width:1.75;stroke-linecap:round;stroke-linejoin:round}
main{max-width:680px;margin:0 auto;padding:28px 24px 90px}h1{font-size:44px;line-height:1.15;margin:0 0 28px;font-weight:600}
h2{font-size:24px;margin:38px 0 10px;font-weight:600}p{margin:0 0 20px}
form{max-width:380px;margin:90px auto;padding:0 24px;font:15px/1.5 system-ui,sans-serif}form h1{font:600 28px/1.2 system-ui,sans-serif;margin:18px 0 26px}
label{display:block;margin:0 0 18px;color:var(--t2)}input{display:block;width:100%;height:46px;margin-top:6px;padding:0 14px;border:1px solid var(--l);border-radius:10px;background:var(--f);color:var(--t);font:16px system-ui,sans-serif}
input:focus{outline:2px solid var(--a);outline-offset:1px}button{width:100%;height:46px;border:0;border-radius:10px;background:var(--a);color:var(--bg);font:600 16px system-ui,sans-serif}
"""


def svg(icon, color="currentColor"):
    return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="%s" stroke-width="1.75" '
            'stroke-linecap="round" stroke-linejoin="round">%s</svg>' % (color, ICONS[icon]))


def page(host, lang):
    i = 0 if lang == "en" else 1
    head = ('<!doctype html><html lang="%s"><meta charset="utf-8"><meta name="viewport" content="width=device-width">'
            '<link rel="icon" type="image/svg+xml" href="/favicon.svg"><title>%s</title><style>%s</style>')
    if host == LOGIN:
        t = ("Town library", "Stadtbibliothek")[i]
        s = (("Sign in", "User name", "Password", "Sign in"), ("Anmelden", "Benutzername", "Passwort", "Anmelden"))[i]
        return head % (lang, t, CSS) + (
            '<form onsubmit="return false">%s<h1>%s</h1><label>%s<input name="username" autocomplete="username"></label>'
            '<label>%s<input type="password" name="password" autocomplete="current-password"></label><button>%s</button></form>'
            % (svg("book"), t, s[1], s[2], s[3]))
    icon, *rest = PAGES[host]
    title, body = rest[i], rest[2 + i]
    out = "".join("<h2>%s</h2>" % p[2:] if p.startswith("# ") else "<p>%s</p>" % p for p in body)
    return head % (lang, title, CSS) + "<header>%s%s</header><main><h1>%s</h1>%s</main>" % (svg(icon), host, title, out)


def make_certs(work):
    os.makedirs(work, exist_ok=True)
    f = lambda n: os.path.join(work, n)
    if os.environ.get("LUNERA_CERTS"):
        f = lambda n: os.path.join(os.environ["LUNERA_CERTS"], n)
        with open(f("ca.pem")) as h:
            return f("leaf.pem"), f("leaf.key"), "".join(l.strip() for l in h if "-----" not in l)
    with open(f("ca.cnf"), "w") as h:
        h.write("[req]\ndistinguished_name=dn\nx509_extensions=ca\nprompt=no\n[dn]\nCN=Demo\n[ca]\nbasicConstraints=critical,CA:TRUE\n"
                "keyUsage=critical,keyCertSign\nsubjectKeyIdentifier=hash\n")
    with open(f("leaf.ext"), "w") as h:
        h.write("basicConstraints=CA:FALSE\nkeyUsage=digitalSignature,keyEncipherment\nextendedKeyUsage=serverAuth\n"
                "subjectAltName=DNS:example.org,DNS:*.example.org\n")
    run = lambda *a: subprocess.run(["openssl", *a], check=True, capture_output=True)
    run("req", "-x509", "-newkey", "rsa:2048", "-nodes", "-days", "30", "-sha256", "-config", f("ca.cnf"), "-keyout", f("ca.key"), "-out", f("ca.pem"))
    run("req", "-newkey", "rsa:2048", "-nodes", "-sha256", "-config", f("ca.cnf"), "-keyout", f("leaf.key"), "-out", f("leaf.csr"))
    run("x509", "-req", "-in", f("leaf.csr"), "-CA", f("ca.pem"), "-CAkey", f("ca.key"), "-CAcreateserial", "-days", "30", "-sha256",
        "-extfile", f("leaf.ext"), "-out", f("leaf.pem"))
    with open(f("ca.pem")) as h:
        return f("leaf.pem"), f("leaf.key"), "".join(l.strip() for l in h if "-----" not in l)


class Site:
    def __init__(self, lang, work):
        cert, key, self.ca = make_certs(work)

        class Handler(http.server.BaseHTTPRequestHandler):
            def do_GET(self):
                host = (self.headers.get("Host") or "").split(":")[0].lower()
                if host in SERVICES and self.path in ("/favicon.svg", "/favicon.ico"):
                    return self.send(200, svg(SERVICES[host], "#5b7f9f"), "image/svg+xml")
                if self.path == "/" and (host in PAGES or host == LOGIN):
                    return self.send(200, page(host, lang), "text/html; charset=utf-8")
                self.send(404, "", "text/plain")

            def send(self, code, text, kind):
                data = text.encode()
                self.send_response(code)
                self.send_header("Content-Type", kind)
                self.send_header("Content-Length", str(len(data)))
                self.end_headers()
                self.wfile.write(data)

            def log_message(self, *a):
                pass

        class Server(http.server.ThreadingHTTPServer):
            def server_bind(self):
                """Ohne Namenssuche im lokalen Netz, sonst fragt macOS nach einer Erlaubnis."""
                socketserver.TCPServer.server_bind(self)
                self.server_name, self.server_port = self.server_address[:2]

        self.httpd = Server(("127.0.0.1", 0), Handler)
        ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        ctx.load_cert_chain(cert, key)
        self.httpd.socket = ctx.wrap_socket(self.httpd.socket, server_side=True, do_handshake_on_connect=False)
        self.port = self.httpd.server_address[1]
        threading.Thread(target=self.httpd.serve_forever, daemon=True).start()

    def prefs(self):
        return {
            "network.dns.localDomains": ",".join(HOSTS),
            "network.socket.forcePort": "443=%d" % self.port,
            "network.trr.mode": 5,
        }

    def proxy_prefs(self):
        """Nur die eigenen Adressen gehen an den lokalen Server, alle anderen direkt ins Netz."""
        import json
        import urllib.parse
        port = self.port

        class Tunnel(socketserver.StreamRequestHandler):
            def handle(self):
                while self.rfile.readline().strip():
                    pass
                self.wfile.write(b"HTTP/1.1 200 OK\r\n\r\n")
                with socket.create_connection(("127.0.0.1", port)) as up:
                    def pipe(a, b):
                        try:
                            while True:
                                d = a.recv(65536)
                                if not d:
                                    break
                                b.sendall(d)
                            b.shutdown(socket.SHUT_WR)
                        except OSError:
                            pass
                    t = threading.Thread(target=pipe, args=(up, self.connection), daemon=True)
                    t.start()
                    pipe(self.connection, up)
                    t.join(5)

        class Server(socketserver.ThreadingTCPServer):
            daemon_threads = True

        srv = Server(("127.0.0.1", 0), Tunnel)
        threading.Thread(target=srv.serve_forever, daemon=True).start()
        pac = 'function FindProxyForURL(u, h) { return %s.includes(h) ? "PROXY 127.0.0.1:%d" : "DIRECT"; }' % (json.dumps(HOSTS), srv.server_address[1])
        return {"network.proxy.type": 2, "network.proxy.autoconfig_url": "data:text/plain," + urllib.parse.quote(pac)}

    def close(self):
        self.httpd.shutdown()
