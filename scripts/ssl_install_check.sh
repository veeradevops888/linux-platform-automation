#!/usr/bin/env bash
set -euo pipefail

CERT_FILE="${1:-}"
KEY_FILE="${2:-}"

if [[ -z "$CERT_FILE" || -z "$KEY_FILE" ]]; then
  echo "Usage: $0 <cert-file> <key-file>"
  exit 1
fi

openssl x509 -in "$CERT_FILE" -noout -subject -issuer -dates
openssl rsa -in "$KEY_FILE" -check -noout
echo "Certificate and key validation completed."
