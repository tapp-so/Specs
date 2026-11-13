#!/usr/bin/env bash
# Backfill tapp-so/Specs from CocoaPods trunk + CDN (verbatim JSON, flat layout).
set -euo pipefail
cd "$(dirname "$0")/.."
for POD in Tapp Tapp-Networking Tapp-Adjust; do
  H=$(printf '%s' "$POD" | md5sum | cut -c1-3); SHARD="${H:0:1}/${H:1:1}/${H:2:1}"
  VERS=$(curl -sf "https://trunk.cocoapods.org/api/v1/pods/$POD" | jq -r '.versions[].name')
  for V in $VERS; do
    OUT="Specs/$POD/$V/$POD.podspec.json"; mkdir -p "$(dirname "$OUT")"
    curl -sfL "https://cdn.cocoapods.org/Specs/$SHARD/$POD/$V/$POD.podspec.json" -o "$OUT"
    jq -e . "$OUT" >/dev/null
    echo "$POD $V ($SHARD)"
  done
done
