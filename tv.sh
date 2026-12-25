#!/usr/bin/env bash
# crt-art — envoie une pièce sur la sortie vidéo externe (TV Curtis via convertisseur HDMI->CVBS).
#
# Usage: ./tv.sh [piece.html] [--tv-only] [--mode 640x480] [flags chromium...]
#        ./tv.sh --restore        remet l'écran interne (eDP-1) seul et éteint l'externe
#   piece par défaut : noel-crt.html (variante craie sur fond noir, calibrée 4:3 / NTSC)
#   --tv-only : éteint eDP-1, l'externe devient primaire (le sketch remplit alors tout l'écran)
#   --mode    : mode demandé à la sortie externe (défaut 640x480, pixels carrés 4:3, NTSC-friendly)
#
# Câblage attendu (onzep = MacBookAir5,1, pas de HDMI ; port Thunderbolt en mini-DP) :
#   onzep --miniDP->HDMI--> [H2O HDMI IN]   (boîtier alimenté DC 15 V, curseur sur NTSC)
#         [CVBS OUT jaune] -> [TV Curtis VIDEO IN jaune]   (TV alimentée DC 12 V, sélecteur sur TV)
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DISPLAY="${DISPLAY:-:0}"

find_ext() {
  local xr c
  xr="$(xrandr --query 2>/dev/null || true)"
  for c in DP-1 DP-2 HDMI-1 HDMI-2 HDMI-A-1 HDMI-A-2 VGA-1; do
    if grep -qE "^${c} connected" <<<"$xr"; then echo "$c"; return 0; fi
  done
  return 1
}

if [[ "${1:-}" == "--restore" ]]; then
  xrandr --output eDP-1 --auto --primary
  if OUT="$(find_ext)"; then xrandr --output "$OUT" --off; fi
  echo "tv.sh: écran interne rétabli ($(xrandr --query | awk '$1=="eDP-1"{print ($3=="primary"?$4:$3)}'))"
  exit 0
fi

PIECE="noel-crt.html"
TV_ONLY=0
MODE="640x480"
PASS=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --tv-only) TV_ONLY=1; shift ;;
    --mode) MODE="$2"; shift 2 ;;
    -*) PASS+=("$1"); shift ;;
    *) PIECE="$1"; shift ;;
  esac
done
[[ -f "$DIR/$PIECE" ]] || { echo "tv.sh: pièce introuvable: $PIECE" >&2; exit 1; }

OUT="$(find_ext || true)"
if [[ -z "$OUT" ]]; then
  cat >&2 <<'EOF'
tv.sh: aucun écran externe détecté (DP-1/DP-2/HDMI-*/VGA-1 tous "disconnected").
  1. adaptateur mini-DP→HDMI dans le port Thunderbolt du MacBook
  2. câble HDMI → boîtier « H2O HDMI to CVBS Auto Scaler » (HDMI INPUT), alimenté DC 15 V
  3. curseur du boîtier sur NTSC
  4. RCA jaune (CVBS OUT) → prise jaune VIDEO IN de la TV Curtis (DC 12 V)
  5. TV allumée, sélecteur sur TV (pas RADIO)
  puis relancer ./tv.sh
EOF
  exit 1
fi
echo "tv.sh: sortie externe = $OUT"

# mode 4:3 demandé (créé via cvt s'il n'est pas offert par le connecteur)
if ! xrandr --output "$OUT" --mode "$MODE" 2>/dev/null; then
  echo "tv.sh: mode $MODE absent sur $OUT — création via cvt…"
  if command -v cvt >/dev/null 2>&1; then
    LINE="$(cvt "${MODE%x*}" "${MODE#*x}" 60 | tail -n +2 | sed 's/^ *//')"
    NEW="$(awk '{print $1}' <<<"$LINE")"
    xrandr --newmode $LINE 2>/dev/null || true
    xrandr --addmode "$OUT" "$NEW" 2>/dev/null || true
    xrandr --output "$OUT" --mode "$NEW"
  else
    echo "tv.sh: cvt absent (apt install x11-xserver-utils)" >&2; exit 1
  fi
fi

if [[ "$TV_ONLY" -eq 1 ]]; then
  xrandr --output "$OUT" --primary --output eDP-1 --off
  POS="0,0"
else
  POS="$(xrandr --query | awk -v o="$OUT" '$1==o && $2=="connected"{print $3}' | sed -E 's/.*\+([0-9]+)\+([0-9]+)/\1,\2/')"
fi
echo "tv.sh: $OUT en $MODE @ $POS — lancement de $PIECE"

exec "$DIR/run.sh" "$PIECE" --window-position="$POS" "${PASS[@]}"
