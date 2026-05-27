# Demo — guida narrativa per ContainerDay 2026

Questa directory contiene gli script che supportano la demo live del talk B di ContainerDay 2026.

**Nota:** il progetto originale aveva qui un Docker Compose stack per testare il provider con Keycloak. Quel materiale è stato spostato — qui resta solo la demo didattica per il talk.

## Ordine narrativo del talk

### Atto 1 — Il modello dei layer (`dd-rm-demo/`)

> "Inizio dal punto meno ovvio." Build di una mini-immagine che crea 100MB e li cancella. La size finale è 105MB, non 5MB.

```bash
docker build -t dd-rm-demo demo/dd-rm-demo
docker image inspect dd-rm-demo --format '{{.Size}}' | numfmt --to=iec
docker history dd-rm-demo
```

### Atto 2 — Confronto delle tre versioni (`compare.sh`)

> "Adesso applichiamo questo principio a un caso reale. Stessa app, tre Dockerfile."

```bash
./demo/compare.sh
```

Output: tabella con v1-naive (~1.2GB), v2-multistage (~250MB), v3-hardened (~120MB).

### Atto 3 — Apertura del sipario (`inspect-layers.sh`)

> "Cosa c'è dentro ognuna?"

```bash
./demo/inspect-layers.sh v1-naive
./demo/inspect-layers.sh v3-hardened
```

Confronto: v1 ha 15+ layer con apt, maven, build artifact ridondanti; v3 ha 2-3 layer puliti.

### Atto 4 — Attack surface (`scan-all.sh`)

> "Trivy scan: i CVE non spariscono perché hai patchato — spariscono perché hai rimosso i pacchetti che li portavano."

```bash
./demo/scan-all.sh
```

## Tempistiche live (target)

| Atto | Durata | Note |
|------|--------|------|
| dd-rm-demo | 2-3 min | build veloce (alpine), shock value alto |
| compare.sh | 1-2 min se build già fatta, 5+ min cold | **pre-buildare prima del talk** |
| inspect-layers | 2 min | scroll selettivo dell'history |
| scan-all | 2-3 min se DB Trivy aggiornato | **scaricare il DB Trivy prima** |

**IMPORTANTE prima del talk:**
1. Lanciare `./compare.sh` (warm up cache, base images)
2. Lanciare `trivy image --download-db-only` (warm up DB Trivy)
3. Verificare che `dd-rm-demo` build velocemente
