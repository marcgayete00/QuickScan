#!/bin/bash

# Verificar si se pasó la IP como argumento
if [ -z "$1" ]; then
  echo "Uso: $0 <IP>"
  exit 1
fi

IP=$1

OUTPUT=$(nmap -p- --min-rate=2000 -sS -n $IP)

echo "$OUTPUT"

# Extraer puertos abiertos
PORTS=$(echo "$OUTPUT" \
  | grep "/tcp" \
  | grep "open" \
  | cut -d '/' -f1 \
  | tr '\n' ',' \
  | sed 's/,$//')

# Copiar al portapapeles
echo -n "$PORTS" | xclip -selection clipboard

echo "Puertos copiados al portapapeles."

OUTPUT=$(nmap -p $PORTS -sV -sS -n -T4 -O $IP)

echo "$OUTPUT"

