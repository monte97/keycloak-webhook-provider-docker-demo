# keycloak-webhook-provider — versione didattica per ContainerDay 2026

Questo è un **fork didattico** del progetto reale [monte97/keycloak-webhook-provider](https://github.com/monte97/keycloak-webhook-provider). Il codice applicativo è invariato. Le aggiunte sono tre Dockerfile che mostrano la trasformazione di un'immagine container dal naive al production-ready.

## Cosa dimostra

Numeri misurati (Trivy scan + Docker images, 2026-05-27):

| Versione | Approccio | Size | CRITICAL+HIGH |
|----------|-----------|------|---------------|
| `Dockerfile.v1-naive` | single-stage, root, ridondante | **1.47GB** | **91** (5C+86H) |
| `Dockerfile.v2-multistage` | Maven builder + JRE, layer ordering corretto | **295MB** | **8** (0C+8H) |
| `Dockerfile.v3-hardened` | + distroless, non-root, BuildKit cache mount | **227MB** | **7** (1C+6H) |

Trasformazione: -85% sulla size, -92% sui CVE CRITICAL+HIGH. I CVE non spariscono perché abbiamo patchato qualcosa — spariscono perché abbiamo rimosso i pacchetti che li portavano (curl, wget, vim, apt cache, build tool, runtime JDK invece di JRE, base Debian completa invece di distroless minimale).

## Prerequisiti

- Docker 23+ (BuildKit attivo di default)
- `trivy` installato localmente ([istruzioni](https://aquasecurity.github.io/trivy/latest/getting-started/installation/))
- `numfmt` (parte di coreutils, presente su Linux/macOS)

Verifica:
```bash
docker version --format '{{.Server.Version}}'
trivy --version
numfmt --version | head -1
```

## Usare la demo

```bash
# Build delle tre immagini + confronto dimensioni
./demo/compare.sh

# Ispezionare i layer di una specifica versione
./demo/inspect-layers.sh v1-naive
./demo/inspect-layers.sh v3-hardened

# Trivy scan side-by-side
./demo/scan-all.sh

# La demo "RUN rm non rimuove" — il momento "aha" del modello layer
docker build -t dd-rm-demo demo/dd-rm-demo
docker inspect dd-rm-demo --format '{{.Size}}' | numfmt --to=iec
docker history dd-rm-demo
```

## Link al progetto originale

- Progetto reale: <https://github.com/monte97/keycloak-webhook-provider>
- Talk: ContainerDay 2026, 15 ottobre 2026, Bologna
- Articoli derivati: in arrivo su [montelli.dev](https://montelli.dev)
