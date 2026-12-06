#!/usr/bin/env bash
# Pick a random wallpaper from ~/Pictures/Wallpapers (never the current one)
# and set it for both light/dark GNOME backgrounds without distorting it.
set -euo pipefail

DIR="$HOME/Pictures/Wallpapers"
SCHEMA="org.gnome.desktop.background"
# Always use the system gsettings (dconf backend). Homebrew's gsettings can end
# up first on PATH and writes to the keyfile backend, which GNOME Shell ignores.
GSETTINGS=/usr/bin/gsettings

mapfile -t files < <(find "$DIR" -maxdepth 1 -type f \
  \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \
     -o -iname '*.webp' -o -iname '*.jxl' -o -iname '*.avif' \) | sort)

[ "${#files[@]}" -eq 0 ] && exit 0

# Current wallpaper as a plain path (strip quotes and file:// prefix).
current=$("$GSETTINGS" get "$SCHEMA" picture-uri 2>/dev/null || true)
current=${current#\'}
current=${current%\'}
current=${current#file://}

pick=""
if [ "${#files[@]}" -gt 1 ]; then
  for _ in $(seq 1 30); do
    candidate=${files[RANDOM % ${#files[@]}]}
    if [ "$candidate" != "$current" ]; then
      pick=$candidate
      break
    fi
  done
fi
[ -z "$pick" ] && pick=${files[RANDOM % ${#files[@]}]}

uri=$(python3 -c 'import pathlib,sys; print(pathlib.Path(sys.argv[1]).as_uri())' "$pick")

"$GSETTINGS" set "$SCHEMA" picture-uri "$uri"
"$GSETTINGS" set "$SCHEMA" picture-uri-dark "$uri"
# "zoom" = fill the whole screen, keep aspect ratio, crop the overflow
# (no borders, no stretching).
"$GSETTINGS" set "$SCHEMA" picture-options 'zoom'

# Keep the lock screen in sync when supported.
"$GSETTINGS" set org.gnome.desktop.screensaver picture-uri "$uri" 2>/dev/null || true
"$GSETTINGS" set org.gnome.desktop.screensaver picture-options 'zoom' 2>/dev/null || true

printf 'Wallpaper set: %s\n' "$pick"
