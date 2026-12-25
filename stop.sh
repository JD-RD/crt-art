#!/usr/bin/env bash
# crt-art — ferme la fenêtre plein écran lancée par run.sh (profil dédié uniquement).
set -euo pipefail
PROFILE="${XDG_CACHE_HOME:-$HOME/.cache}/crt-art-chromium"
if pgrep -f -- "--user-data-dir=$PROFILE" >/dev/null 2>&1; then
  pkill -f -- "--user-data-dir=$PROFILE" && echo "crt-art: fenêtre fermée"
else
  echo "crt-art: rien à fermer"
fi
