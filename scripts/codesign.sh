#!/bin/bash
# Sign the built Sotto.app and SottoAudio.driver.
#   SIGN_IDENTITY  certificate SHA-1 or name; ad-hoc ("-") when unset
#   KEYCHAIN_PATH  keychain holding the identity (optional)
# Run after `make app driver` and before scripts/make_pkg.sh. The Team ID of the
# identity must match the one the driver was built with (make SOTTO_TEAM_ID=...),
# or the driver refuses the app's writes to the bridge.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IDENTITY="${SIGN_IDENTITY:--}"
args=(--force --timestamp=none --sign "$IDENTITY")
[ -n "${KEYCHAIN_PATH:-}" ] && args+=(--keychain "$KEYCHAIN_PATH")
for bundle in "$ROOT/driver/build/SottoAudio.driver" "$ROOT/app/build/Sotto.app"; do
  [ -d "$bundle" ] || { echo "missing $bundle"; exit 1; }
  codesign "${args[@]}" "$bundle"
  codesign --verify --strict --verbose=2 "$bundle"
done
