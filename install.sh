#!/usr/bin/env bash
# Install custom System Monitor sensor faces for KDE Plasma 6.
set -euo pipefail
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/sensorfaces"
DST="${XDG_DATA_HOME:-$HOME/.local/share}/ksysguard/sensorfaces"
mkdir -p "$DST"
for d in "$SRC"/org.kde.ksysguard.*; do
  name="$(basename "$d")"
  rm -rf "${DST:?}/$name"
  cp -r "$d" "$DST/$name"
  echo "Installed $name"
done
if [[ "${1:-}" == "--restart" ]]; then
  kquitapp6 plasmashell || true
  sleep 2
  (kstart plasmashell >/dev/null 2>&1 &)
fi
