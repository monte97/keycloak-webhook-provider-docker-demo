# Demo: RUN rm non rimuove

Mini-Dockerfile che dimostra il concetto centrale del modello dei layer: ogni `RUN` produce un layer immutabile. Cancellare un file in un layer *successivo* lo nasconde dalla view del filesystem finale, ma **il file resta nel layer precedente**, quindi nell'immagine.

## Riproduzione live

```bash
docker build -t dd-rm-demo .

# La size totale è ~105MB, NON ~5MB
docker image inspect dd-rm-demo --format '{{.Size}}' | numfmt --to=iec

# docker history mostra esplicitamente il layer da 100MB
docker history dd-rm-demo
```

## Cosa raccontare al pubblico

> "Ho creato un file da 100MB, poi l'ho cancellato. L'immagine pesa 105MB, non 5MB. Il file c'è ancora — è nascosto dal layer del rm sopra, ma occupa spazio. Questa è la regola fondamentale: non puoi togliere qualcosa che hai già messo, puoi solo non metterlo."
