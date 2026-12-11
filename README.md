# 🛡️ Auditoria de Segurança: Simulação de Força Bruta com Medusa

Este repositório documenta um laboratório prático de análise de vulnerabilidades e testes de intrusão focados em ataques de força bruta (*Brute Force*) e pulverização de senhas (*Password Spraying*), utilizando o **Kali Linux** e a ferramenta **Medusa** em ambiente controlado.

> ⚠️ **Aviso Legal:** Todo o conteúdo deste projeto tem fins exclusivamente educacionais e de pesquisa em segurança defensiva. Os testes foram realizados apenas em máquinas virtuais próprias e isoladas.

---

## 🎯 Objetivos do Projeto
* Compreender o funcionamento de ataques automatizados contra serviços de rede e aplicações web.
* Testar a resiliência de credenciais nos serviços **FTP**, **HTTP (Formulários Web)** e **SMB**.
* Documentar evidências técnicas e propor medidas eficazes de mitigação e endurecimento (*hardening*).

---

## 🖥️ Ambiente de Laboratório
* **Máquina Atacante:** Kali Linux (VirtualBox - Rede *Host-Only*)
* **Alvos Vulneráveis:** Metasploitable 2 e DVWA (*Damn Vulnerable Web Application*)
* **Ferramenta Principal:** Medusa

---

## 📂 Estrutura do Repositório
* `/wordlists`: Listas customizadas de usuários e senhas utilizadas nos testes.
* `/scripts`: Scripts em Bash automatizados para execução dos cenários de auditoria.
* `/images`: Capturas de tela evidenciando a execução e os resultados obtidos.

---

## 🚀 Cenários Executados

### 1. Força Bruta em Serviço FTP (Metasploitable 2)
```bash
medusa -h <IP_ALVO> -U wordlists/usuarios.txt -P wordlists/senhas.txt -M ftp -t 4
```

### 2. Força Bruta em Formulário Web (DVWA)
```bash
medusa -h <IP_ALVO> -u admin -P wordlists/senhas.txt -M http -m DIR:/dvwa/login.php -m DENY-SIGNAL:"Login failed"
```

### 3. Password Spraying em SMB
```bash
medusa -h <IP_ALVO> -U wordlists/usuarios.txt -p <SENHA_COMUM> -M smbnt
```

---

## 📸 Evidências
* `images/01-ftp-sucesso.png` – Credenciais válidas identificadas no serviço FTP.
* `images/02-dvwa-bruteforce.png` – Execução do módulo HTTP no DVWA.
* `images/03-smb-spraying.png` – Resultado da verificação no serviço SMB.

---

## 🛡️ Medidas de Mitigação
1. **Política de Senhas Fortes:** Exigir complexidade mínima, tamanho adequado e bloqueio de senhas comuns.
2. **Bloqueio de Conta e Rate Limiting:** Limitar tentativas consecutivas de login e aplicar atrasos progressivos (*throttling*).
3. **Autenticação Multifator (MFA):** Adicionar uma segunda camada de verificação além da senha.
4. **Monitoramento e IPS:** Utilizar ferramentas como **Fail2Ban** para banir automaticamente IPs com comportamento suspeito.
5. **Desativação de Protocolos Inseguros:** Substituir FTP por **SFTP** e desabilitar versões obsoletas do SMB (como SMBv1).
