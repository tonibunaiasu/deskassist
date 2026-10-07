#!/usr/bin/env bash
# Instalează serverul DeskAssist. Se rulează pe Hermes, ca root.
# Scriptul nu atinge nimic din afara /opt/deskassist, în afară de regulile ufw.
set -euo pipefail
DIR=/opt/deskassist
COMPOSE_URL=https://raw.githubusercontent.com/tonibunaiasu/deskassist/main/server/docker-compose.yml

command -v docker >/dev/null || { echo "STOP: Docker nu e instalat."; exit 1; }
docker compose version >/dev/null 2>&1 || { echo "STOP: lipsește docker compose."; exit 1; }

if [ ! -f "$DIR/docker-compose.yml" ] && ss -ltnuH | grep -Eq ':2111[5-7]\b'; then
  echo "STOP: un alt program folosește deja porturile 21115-21117:"
  ss -ltnup | grep -E ':2111[5-7]\b'
  exit 1
fi

mkdir -p "$DIR"
curl -fsSL "$COMPOSE_URL" -o "$DIR/docker-compose.yml"
cd "$DIR"
docker compose pull -q
docker compose up -d

if command -v ufw >/dev/null && ufw status | grep -q "Status: active"; then
  ufw allow 21115:21117/tcp
  ufw allow 21116/udp
fi

for _ in $(seq 1 30); do [ -s data/id_ed25519.pub ] && break; sleep 1; done
[ -s data/id_ed25519.pub ] || { echo "STOP: cheia nu a apărut. Vezi: docker compose logs"; exit 1; }

echo
docker compose ps
echo
echo "IP public al serverului: $(curl -4 -fsS https://ifconfig.me || echo necunoscut)"
echo
echo "Cheia PUBLICĂ (nu e secretă, o poți trimite în chat):"
cat data/id_ed25519.pub
echo
echo
echo "NU trimite nimănui fișierul $DIR/data/id_ed25519 (fără .pub). Acela e cheia privată."
