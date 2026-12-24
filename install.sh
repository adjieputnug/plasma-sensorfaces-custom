#!/usr/bin/env bash
# Install custom System Monitor sensor faces for KDE Plasma 6 (universal Linux).
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/sensorfaces"
DST="${XDG_DATA_HOME:-$HOME/.local/share}/ksysguard/sensorfaces"

restart_plasma() {
  if command -v systemctl >/dev/null 2>&1 && systemctl --user is-active --quiet plasma-plasmashell.service 2>/dev/null; then
    systemctl --user restart plasma-plasmashell.service
  elif command -v kquitapp6 >/dev/null 2>&1 && command -v kstart >/dev/null 2>&1; then
    kquitapp6 plasmashell || true
    sleep 2
    (kstart plasmashell >/dev/null 2>&1 &)
  elif command -v plasmashell >/dev/null 2>&1; then
    (plasmashell --replace >/dev/null 2>&1 &)
  else
    echo "Please log out and log back in (or restart plasmashell) to apply changes."
  fi
}

mkdir -p "$DST"
for d in "$SRC"/org.kde.ksysguard.*; do
  name="$(basename "$d")"
  rm -rf "${DST:?}/$name"
  cp -r "$d" "$DST/$name"
  echo "Installed $name -> $DST/$name"
done

if [[ "${1:-}" == "--restart" ]]; then
  restart_plasma
fi
