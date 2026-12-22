#!/bin/bash
# What has to pass before a change is done. Claude, CI and people run the same script.
#
#   bash scripts/check.sh          tests, and the trial service and translations once they are on this branch (seconds)
#   bash scripts/check.sh --full   also draws every screen (7 watch sizes, every language) and fails on cut or
#                                  overlapping text (minutes; Ubuntu, for the fonts)
#   bash scripts/check.sh --setup  only installs what the checks and the simulator need
#
# Runs every check, shows the output of the ones that failed, and exits 1 if any did.

SELF="$(cd "$(dirname "$0")" && pwd)/check.sh"
cd "$(dirname "$SELF")/.." || exit 1
SIM=.dev/tools/sim
DEVICES="trex3pro round466 round416 round360 sq390x450 sq432x514 sq320x380"

# One watch size in every language; render.py exits 0 even when it finds problems, so its count is read
if [ "$1" = --sim ]; then
  out="$PWD/$SIM/out/$2"
  mkdir -p "$out"
  node $SIM/run.mjs "$out" "$2" > "$out/log.txt" 2>&1 &&
    python3 $SIM/render.py "$out" >> "$out/log.txt" 2>&1 &&
    grep -q '^0 layout problems' "$out/log.txt" && exit 0
  echo "$2: pictures and problems.txt are in $out"
  tail -n 5 "$out/log.txt"
  head -n 20 "$out/problems.txt" 2>/dev/null
  exit 1
fi

setup() {
  [ -d node_modules ] || npm ci --no-audit --no-fund || return 1
}
# without these fonts render.py quietly measures with another one, and a pass means nothing
setup_screens() {
  if [ ! -f /usr/share/fonts/opentype/inter/Inter-Medium.otf ] || [ ! -f /usr/share/fonts/opentype/ipafont-gothic/ipag.ttf ]; then
    local sudo=$([ "$(id -u)" = 0 ] || echo sudo)
    $sudo apt-get update -qq && $sudo apt-get install -y -qq fonts-inter fonts-ipafont-gothic || return 1
  fi
  python3 -c 'import numpy, PIL, segno' 2>/dev/null ||
    python3 -m pip install -q --break-system-packages numpy pillow segno
}

if [ "$1" = --setup ]; then
  setup && setup_screens
  exit
fi

failed=0
log=$(mktemp)
check() {
  local name=$1
  shift
  if "$@" > "$log" 2>&1; then
    echo "ok    $name"
  else
    echo "FAIL  $name"
    tail -n 60 "$log"
    failed=1
  fi
}

setup || exit 1

check "tests" npm test
[ -f shared/licence.js ] && check "payments on (KPAY_TEST = false)" grep -q "^export const KPAY_TEST = false" shared/licence.js
[ -f .dev/tools/trial-server/test.js ] && check "trial service" node .dev/tools/trial-server/test.js
[ -f .dev/tools/i18n/build.mjs ] && check "translations" node .dev/tools/i18n/build.mjs --check

if [ "$1" = --full ]; then
  setup_screens || exit 1
  check "screens" xargs -P "$(nproc)" -n 1 bash "$SELF" --sim <<< "$DEVICES"
fi

rm -f "$log"
[ $failed = 0 ] && echo "All checks passed" || echo "Some checks failed"
exit $failed
