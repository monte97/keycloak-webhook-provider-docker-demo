#!/usr/bin/env bash
# Trivy scan side-by-side delle tre immagini, conteggio CVE CRITICAL/HIGH.
# Usa trivy locale se presente, altrimenti il container ufficiale aquasec/trivy.
set -euo pipefail

# Definisce la funzione trivy_scan in base a cosa è disponibile.
if command -v trivy >/dev/null 2>&1; then
    trivy_scan() { trivy "$@"; }
else
    echo "(trivy locale non trovato — uso il container aquasec/trivy)" >&2
    trivy_scan() {
        docker run --rm \
            -v /var/run/docker.sock:/var/run/docker.sock \
            aquasec/trivy:latest "$@"
    }
fi

for tag in v1-naive v2-multistage v3-hardened; do
    image="kc-demo:${tag}"
    if ! docker image inspect "$image" >/dev/null 2>&1; then
        echo "skip: $image non costruita. Lancia ./compare.sh prima."
        continue
    fi
    json=$(trivy_scan image --quiet --severity CRITICAL,HIGH --format json "$image" 2>/dev/null)
    crit=$(printf '%s' "$json" | grep -c '"Severity": "CRITICAL"' || true)
    high=$(printf '%s' "$json" | grep -c '"Severity": "HIGH"' || true)
    printf "%-16s CRITICAL=%-4s HIGH=%-4s TOTALE=%s\n" "$tag" "$crit" "$high" "$((crit + high))"
done
