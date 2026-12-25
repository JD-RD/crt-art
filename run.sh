#!/usr/bin/env bash
# crt-art — lance une pièce en plein écran dans Chromium avec WebGL accéléré matériel.
# Usage: ./run.sh [piece.html] [flags chromium en plus...]   (défaut: index.html, ex: plasma.html)
# Arrêt: touche q / Échap dans la fenêtre, ou ./stop.sh
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PIECE="index.html"
if [[ $# -gt 0 && "$1" != -* ]]; then PIECE="$1"; shift; fi
[[ -f "$DIR/${PIECE%%#*}" ]] || { echo "crt-art: pièce introuvable: $PIECE" >&2; exit 1; }
URL="file://$DIR/$PIECE"   # accepte un fragment : ./run.sh noel-crt.html#scale=0.5&fps=20&static
PROFILE="${XDG_CACHE_HOME:-$HOME/.cache}/crt-art-chromium"
BIN="$(command -v chromium || command -v chromium-browser || command -v google-chrome || true)"
[[ -n "$BIN" ]] || { echo "crt-art: aucun chromium trouvé" >&2; exit 1; }

# Profil dédié : ne touche pas au profil Chromium de tous les jours.
exec "$BIN" \
  --app="$URL" \
  --start-fullscreen \
  --use-angle=gl \
  --ignore-gpu-blocklist \
  --user-data-dir="$PROFILE" \
  --no-first-run --no-default-browser-check \
  --disable-infobars --hide-scrollbars \
  --disable-features=Translate,MediaRouter \
  --password-store=basic --use-mock-keychain \
  --autoplay-policy=no-user-gesture-required \
  --disable-accelerated-video-decode \
  --disable-background-timer-throttling \
  --disable-backgrounding-occluded-windows \
  --disable-renderer-backgrounding \
  "$@"
