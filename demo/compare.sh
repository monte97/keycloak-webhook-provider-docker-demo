#!/usr/bin/env bash
# Build le tre versioni dell'immagine e confronta le dimensioni.
set -euo pipefail

cd "$(dirname "$0")/.."

echo "==> build v1-naive"
docker build -f Dockerfile.v1-naive -t kc-demo:v1-naive . >/dev/null

echo "==> build v2-multistage"
docker build -f Dockerfile.v2-multistage -t kc-demo:v2-multistage . >/dev/null

echo "==> build v3-hardened"
DOCKER_BUILDKIT=1 docker build -f Dockerfile.v3-hardened -t kc-demo:v3-hardened . >/dev/null

echo
echo "==> confronto dimensioni"
docker images kc-demo --format "table {{.Tag}}\t{{.Size}}\t{{.CreatedAt}}"
