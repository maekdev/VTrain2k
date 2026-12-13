#!/usr/bin/env bash
# Startet einen kleinen lokalen Webserver für VTrain2k-IRREG,
# damit die App im Browser getestet werden kann (Service Worker & PWA
# benötigen einen Webserver – ein direkter Doppelklick auf index.html reicht nicht).
#
# Aufruf:  ./start-server.sh
# Port:    PORT=9000 ./start-server.sh
# Netzwerk: HOST=0.0.0.0 ./start-server.sh  (für andere Geräte im lokalen Netz)

set -e
cd "$(dirname "$0")"

PORT="${PORT:-8080}"
HOST="${HOST:-127.0.0.1}"

echo "VTrain2k-IRREG – lokaler Testserver"
echo "------------------------------------"
echo "  Adresse : http://$HOST:$PORT/"
echo "  (Für andere Geräte im lokalen Netz: HOST=0.0.0.0 ./start-server.sh)"
echo "  Beenden : Strg+C"
echo ""

if command -v python3 >/dev/null 2>&1; then
  exec python3 -m http.server "$PORT" --bind "$HOST"
elif command -v python >/dev/null 2>&1; then
  exec python -m http.server "$PORT" --bind "$HOST"
else
  echo "Keine python3/python-Installation gefunden."
  echo "Bitte installiere Python oder Node und passe das Skript an."
  exit 1
fi
