# Dimostra che RUN rm in un layer separato non rimuove i dati dall'immagine.
# I 100MB del file restano nel layer precedente, l'immagine finale è ~105MB, non ~5MB.
FROM alpine:3.19
RUN dd if=/dev/zero of=/big-file bs=1M count=100
RUN rm /big-file
