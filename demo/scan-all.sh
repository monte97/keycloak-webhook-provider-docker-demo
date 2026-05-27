#!/usr/bin/env bash
# Trivy scan side-by-side delle tre immagini, focus su CVE CRITICAL/HIGH.
set -euo pipefail

if ! command -v trivy >/dev/null 2>&1; then
    echo "errore: trivy non installato. Vedi README." >&2
    exit 1
fi

for tag in v1-naive v2-multistage v3-hardened; do
    image="kc-demo:${tag}"
    echo "==================================="
    echo "trivy ${image}"
    echo "==================================="
    if ! docker image inspect "$image" >/dev/null 2>&1; then
        echo "skip: $image non costruita. Lancia ./compare.sh prima."
        continue
    fi
    trivy image --quiet --severity CRITICAL,HIGH --format table "$image" \
        | tail -n 40 \
        | grep -E "^Total:|CRITICAL|HIGH|^[A-Za-z0-9].*\(.*\)" \
        || echo "nessun risultato CRITICAL/HIGH"
    echo
done
