#!/usr/bin/env bash
# Run locally on a trusted computer. This script creates a new permanent key.
set -euo pipefail

OUT="${1:-$PWD/vecdraw-release.jks}"
if [[ -e "$OUT" ]]; then
  echo "Refusing to overwrite existing keystore: $OUT" >&2
  exit 1
fi
command -v keytool >/dev/null 2>&1 || {
  echo "JDK keytool is required. Install a JDK, then retry." >&2
  exit 1
}

keytool -genkeypair -v \
  -keystore "$OUT" \
  -alias vecdraw-release \
  -keyalg RSA -keysize 4096 \
  -validity 10000

chmod 600 "$OUT" 2>/dev/null || true
printf '\nCreated: %s\n' "$OUT"
printf 'Now record the SHA-256 certificate fingerprint securely:\n'
keytool -list -v -keystore "$OUT" -alias vecdraw-release
printf '\nBack up this keystore securely. Never commit or upload it to the repository.\n'
