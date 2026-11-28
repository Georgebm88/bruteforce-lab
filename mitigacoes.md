# Medidas de Mitigação — Ataques de Força Bruta

## FTP
- Desabilitar login anônimo
- Usar SFTP/FTPS em vez de FTP puro (sem criptografia)
- Implementar `fail2ban` para bloquear IPs após N tentativas falhas
- Restringir acesso por firewall/VPN

## Aplicações Web (ex.: DVWA)
- Implementar CAPTCHA após algumas tentativas falhas
- Rate limiting por IP e por conta
- Bloqueio temporário de conta após tentativas excessivas
- Autenticação multifator (MFA)
- Mensagens de erro genéricas (não revelar se o usuário existe ou não)

## SMB
- Desabilitar SMBv1
- Política de bloqueio de conta (account lockout policy)
- Monitorar tentativas de autenticação em massa (possível password spraying)
- Segmentação de rede / acesso restrito a administradores via VPN
- Auditoria e alertas via SIEM

## Gerais
- Política de senhas fortes + bloqueio de senhas comuns (dictionary check)
- Rotação de credenciais e uso de gerenciador de senhas
- Monitoramento contínuo de logs de autenticação
- Testes de segurança periódicos (pentest/red team) em ambiente controlado
