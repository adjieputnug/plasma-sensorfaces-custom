#!/usr/bin/env bash
# Remove custom System Monitor sensor faces installed by install.sh.
set -euo pipefail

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

for n in horizontalbars.left horizontalbars.right textonly.right; do
  rm -rf "${DST:?}/org.kde.ksysguard.$n"
  echo "Removed org.kde.ksysguard.$n"
done

if [[ "${1:-}" == "--restart" ]]; then
  restart_plasma
fi
