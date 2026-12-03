#!/bin/bash
#Este script es la copia de seguridad de la web
ORIGEN="/var/www"
DESTINO="/backups"
FECHA=$(date +%Y-%m-%d)

mkdir -p "$DESTINO"
tar -czf "$DESTINO/web_$FECHA.tar.gz" "$ORIGEN"
find "$DESTINO" -name "web_*.tar.gz" -mtime +7 -delete
echo "Copia terminada"


