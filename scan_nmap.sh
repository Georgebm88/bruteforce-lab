#!/bin/bash
# Reconhecimento inicial do alvo - identifica serviços e versões
# Uso: ./scan_nmap.sh <IP_ALVO>

ALVO=${1:-192.168.56.20}

echo "[*] Escaneando $ALVO ..."
nmap -sV -p- --open "$ALVO" -oN "nmap_scan_${ALVO}.txt"

echo "[*] Resultado salvo em nmap_scan_${ALVO}.txt"
