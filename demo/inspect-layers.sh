#!/usr/bin/env bash
# Mostra storia dei layer e dimensione totale di una specifica immagine.
# Uso: ./inspect-layers.sh <tag>     # default: v1-naive
set -euo pipefail

TAG="${1:-v1-naive}"
IMAGE="kc-demo:${TAG}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
    echo "errore: immagine $IMAGE non trovata. Lancia prima ./compare.sh" >&2
    exit 1
fi

echo "==> docker history $IMAGE"
docker history --no-trunc --format "table {{.Size}}\t{{.CreatedBy}}" "$IMAGE"

echo
echo "==> dimensione totale immagine"
docker image inspect "$IMAGE" --format '{{.Size}}' | numfmt --to=iec
