#!/bin/bash

# Avoid spawning multiple lock instances if xss-lock fires twice
if pgrep -x i3lock >/dev/null; then
    exit 0
fi

# Nord-inspired muted palette (RRGGBBAA)
BG_CLEAR='2e344000'      # Transparent inside ring
RING_IDLE='4c566aff'     # Subtle muted slate (instead of harsh white d8d8d8)
KEY_HL='81a1c1ff'        # Muted Nord blue (typing)
BS_HL='bf616aff'         # Muted Nord red (backspace)
VERIF='4c566aff'         # Soft frost cyan (verifying)
WRONG='bf616aff'         # Muted Nord red (wrong password)
TEXT_MAIN='d8dee9ff'     # Soft snow white (clock)
TEXT_DIM='6c7689ff'      # Dim slate gray (date)
BLANK='00000000'

# Optional: pause media/notifications while locked (uncomment if you use them)
# playerctl pause 2>/dev/null || true
# dunstctl set-paused true 2>/dev/null || true

i3lock \
  --nofork \
  --blur 8 \
  --clock \
  --indicator \
  --radius 120 \
  --ring-width 5 \
  --time-str="%H:%M" \
  --date-str="%a, %d %b" \
  --time-font="SF Mono" \
  --date-font="SF Mono" \
  --time-size=40 \
  --date-size=16 \
  --time-pos="ix:iy-10" \
  --date-pos="tx:ty+28" \
  --verif-text="" \
  --wrong-text="denied" \
  --noinput-text="" \
  --inside-color="$BG_CLEAR" \
  --ring-color="$RING_IDLE" \
  --line-color="$BLANK" \
  --separator-color="$BLANK" \
  --keyhl-color="$KEY_HL" \
  --bshl-color="$BS_HL" \
  --insidever-color="$BG_CLEAR" \
  --ringver-color="$VERIF" \
  --insidewrong-color="$BG_CLEAR" \
  --ringwrong-color="$WRONG" \
  --time-color="$TEXT_MAIN" \
  --date-color="$TEXT_DIM" \
  --verif-color="$VERIF" \
  --wrong-color="$WRONG" \
  --ignore-empty-password \
  --show-failed-attempts \
  --composite \
  "$@"

# Resume notifications on unlock (if paused above)
# dunstctl set-paused false 2>/dev/null || true
