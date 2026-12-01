#!/usr/bin/env python3
"""
Fallback server for Render *Web Service* deploys.

The recommended way to deploy this site is as a Render Static Site
(see render.yaml) — no start command needed at all.

But if you created a Web Service and Render is demanding a Start Command,
set the service Language/Environment to Python 3 and use:

    python3 server.py

Render sets the PORT environment variable; we bind it on 0.0.0.0.
"""
import os
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer

PORT = int(os.environ.get("PORT", "10000"))


class Handler(SimpleHTTPRequestHandler):
    # Serve index.html for unknown paths (single-page site)
    def send_error(self, code, message=None, explain=None):
        if code == 404:
            self.path = "/index.html"
            return self.do_GET()
        return super().send_error(code, message, explain)


if __name__ == "__main__":
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    server = ThreadingHTTPServer(("0.0.0.0", PORT), Handler)
    print(f"Serving Veloworld MTB Camp on 0.0.0.0:{PORT}", flush=True)
    server.serve_forever()
