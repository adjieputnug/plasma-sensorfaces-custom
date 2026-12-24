#!/usr/bin/env bash
# Remove the custom sensor faces installed by install.sh.
set -euo pipefail
DST="${XDG_DATA_HOME:-$HOME/.local/share}/ksysguard/sensorfaces"
for n in horizontalbars.left horizontalbars.right textonly.right; do
  rm -rf "${DST:?}/org.kde.ksysguard.$n"
  echo "Removed org.kde.ksysguard.$n"
done
