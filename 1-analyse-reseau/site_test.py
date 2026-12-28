"""Mini site de connexion SANS chiffrement (HTTP), pour le labo uniquement."""
from http.server import BaseHTTPRequestHandler, HTTPServer


class Site(BaseHTTPRequestHandler):
    def repondre(self, texte):
        corps = texte.encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(corps)))
        self.end_headers()
        self.wfile.write(corps)

    def do_GET(self):
        self.repondre("<h1>Intranet de test</h1>")

    def do_POST(self):
        self.rfile.read(int(self.headers.get("Content-Length", 0)))
        self.repondre("Connexion reçue")

    def log_message(self, *args):
        pass


print("Site de test sur http://127.0.0.1:8080 (Ctrl+C pour arrêter)")
HTTPServer(("127.0.0.1", 8080), Site).serve_forever()
