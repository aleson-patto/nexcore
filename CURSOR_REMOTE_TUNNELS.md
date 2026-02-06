# Cursor – Remote Tunnels (acessar o projeto de casa sem VPN nem SSH)

Use o **Remote Tunnels** do Cursor para abrir o projeto NexCore (PC da empresa) **no Cursor do seu PC de casa**. Sem configurar VPN, SSH ou firewall.

---

## O que você precisa

- **PC da empresa:** ligado, com Cursor instalado e projeto **D:\NOVO ERP** (NexCore) aberto.
- **PC de casa:** Cursor instalado **ou** só um navegador (Chrome/Edge).
- **Conta:** GitHub ou Microsoft (para o Cursor fazer o tunnel com segurança).

---

## Passo 1: No PC da empresa – ligar o tunnel

1. Abra o **Cursor** no PC da empresa.
2. Abra a pasta do projeto: **File → Open Folder** → escolha **D:\NOVO ERP**.
3. Abra a paleta de comandos: **Ctrl+Shift+P** (ou **Cmd+Shift+P** no Mac).
4. Digite: **tunnel** ou **Remote Tunnels**.
5. Escolha um destes (o nome pode mudar conforme a versão do Cursor):
   - **Remote Tunnels: Turn on Tunnel**, ou  
   - **Turn on Remote Tunnel**, ou  
   - **Dev Tunnels: Turn on Tunnel**.
6. Se pedir, faça login com **GitHub** ou **Microsoft**.
7. O Cursor vai mostrar:
   - um **link** (ex.: `https://vscode.dev/tunnel/...` ou `https://*.devtunnels.ms/...`), ou  
   - um **código** para abrir em outro dispositivo.

**Deixe essa janela do Cursor aberta e o PC da empresa ligado** enquanto você trabalha de casa. O tunnel só funciona com o Cursor rodando na empresa.

---

## Passo 2: No PC de casa – abrir o projeto

### Se você tem Cursor instalado em casa

1. Abra o **Cursor** no PC de casa.
2. **Opção A – Pelo link:**  
   Cole o **link** que apareceu no PC da empresa na barra de endereço do navegador **ou** no Cursor (algumas versões têm **File → Open Link** ou um campo “Open tunnel link”).  
   **Opção B – Pelo Cursor:**  
   **Ctrl+Shift+P** → digite **tunnel** ou **Remote Tunnels** → **Remote Tunnels: Connect to Tunnel** (ou similar). Se pedir, informe o **link** ou o **código** que está no PC da empresa.
3. Quando conectar, você verá a pasta **D:\NOVO ERP** como se estivesse no PC da empresa. Edite e salve normalmente; as alterações ficam no PC da empresa.

### Se você **não** tem Cursor em casa (só navegador)

1. No PC de casa, abra o **Chrome** ou **Edge**.
2. Cole o **link** que está no PC da empresa (ex.: `https://vscode.dev/tunnel/...`) na barra de endereço.
3. O **VS Code for the Web** (ou Cursor no navegador, se o link for do Cursor) abre e você edita o projeto pelo navegador. As alterações também ficam no PC da empresa.

---

## Passo 3: Usar no dia a dia

| Onde | O que fazer |
|------|-------------|
| **Na empresa (antes de ir embora)** | Abrir o Cursor, abrir a pasta **D:\NOVO ERP**, ligar o **Remote Tunnel** (Ctrl+Shift+P → Turn on Tunnel), anotar o link. Deixar o PC **ligado** (e, se possível, sem dormir/suspender). |
| **Em casa** | Abrir o link no Cursor ou no navegador. Trabalhar no projeto; tudo é salvo no PC da empresa. |
| **Quando terminar** | Fechar a aba/sessão em casa. Na empresa, pode desligar o tunnel (ou fechar o Cursor). |

---

## Dicas

- **Link fixo:** Em algumas versões dá para usar sempre o **mesmo link** (nome do tunnel). Assim você não precisa anotar um link novo toda vez.
- **Segurança:** Só quem tem o link (e, se pedido, quem está logado na sua conta GitHub/Microsoft) acessa. Não compartilhe o link.
- **Bench (servidor NexCore):** O tunnel abre só os **arquivos** do projeto. Para **rodar** o bench (`bench start`) você precisa de um terminal no PC da empresa. Com o tunnel ativo, no Cursor de casa você pode abrir o **terminal remoto** (Terminal → New Terminal): esse terminal roda no PC da empresa. Aí você pode rodar `wsl` e depois `cd ~/nexcore-bench && bench start` e acessar no navegador de casa em `http://IP_DO_PC_DA_EMPRESA:8000` (se o IP for acessível, ex.: via Tailscale). Ou rode o bench direto no PC da empresa em outro terminal.

---

## Se não achar “Remote Tunnels” no Cursor

O nome do recurso pode variar:

- Procure por: **tunnel**, **dev tunnel**, **Turn on Tunnel**, **Connect to Tunnel**.
- Ou em **Menu** (superior): **Help** ou **View** → ver se existe opção de “Remote Tunnel” ou “Dev Tunnels”.
- Se a sua versão do Cursor não tiver isso, pode ser que use o mesmo que o **VS Code**: no VS Code o recurso chama **Dev Tunnels**. Você pode conferir no site do Cursor se há instruções atualizadas para “Remote Tunnels” ou “Dev Tunnels”.

---

## Resumo em 3 passos

1. **Na empresa:** Cursor aberto na pasta **D:\NOVO ERP** → **Ctrl+Shift+P** → **Turn on Remote Tunnel** → anotar o **link**.
2. **Em casa:** Abrir esse **link** no Cursor (ou no navegador).
3. Trabalhar no projeto; os arquivos são editados **no PC da empresa**. Sem VPN e sem SSH.

---

## Erro: "An error occurred while setting up tunnel. Would you like to try again?"

Se o tunnel não sobe e aparece essa mensagem, tente na ordem abaixo.

### 1. Conferir login (GitHub / Microsoft)

- O tunnel usa uma conta (GitHub ou Microsoft). Se o login falhou ou expirou, o tunnel não inicia.
- **O que fazer:** Ctrl+Shift+P → **Sign out** (ou "GitHub: Sign out" / "Microsoft: Sign out"). Depois tente **Turn on Tunnel** de novo e faça login quando pedir.
- Ou: **File → Preferences → Settings** → procure por "tunnel" ou "github" / "microsoft" e veja se há opção de reconectar a conta.

### 2. Firewall ou proxy da empresa

- O Cursor precisa de **saída para a internet** (HTTPS) para os servidores do tunnel (ex.: devtunnels.ms, vscode.dev). Se o firewall ou proxy da empresa bloquear, dá erro.
- **O que fazer:**  
  - Teste em outra rede (ex.: celular como hotspot) no **mesmo PC da empresa**. Se funcionar, o bloqueio é da rede da empresa.  
  - Peça ao TI para liberar saída HTTPS para `*.devtunnels.ms`, `vscode.dev`, `*.microsoft.com` (conforme a documentação do Dev Tunnels).  
  - Ou use o tunnel em casa (no PC de casa você liga o tunnel e acessa de outro dispositivo na mesma casa) só para testar.

### 3. Atualizar o Cursor

- Versões antigas podem dar erro com o serviço de tunnel.
- **O que fazer:** **Help → Check for Updates** (ou baixar a versão mais recente do site do Cursor) e instalar. Reinicie o Cursor e tente de novo.

### 4. Antivírus ou segurança corporativa

- Antivírus ou política de segurança podem bloquear o processo do tunnel.
- **O que fazer:** Teste **desativar o antivírus por um minuto** e tentar de novo (só para ver se é isso). Se funcionar, adicione o Cursor como exceção em vez de deixar o antivírus desligado.

### 5. Tentar com VS Code (para testar)

- Se o Cursor usar o mesmo recurso do VS Code (Dev Tunnels), você pode testar no **VS Code**.
- **O que fazer:** Instale o VS Code, abra a pasta D:\NOVO ERP, Ctrl+Shift+P → **Dev Tunnels: Turn on Tunnel**. Se funcionar no VS Code e não no Cursor, o problema é específico do Cursor (versão ou configuração).

### 6. Usar outra opção (enquanto o tunnel não funciona)

- **Git:** coloque o projeto em GitHub/GitLab; em casa faça `git pull`, edite, `git push`. Sem tunnel.
- **Tailscale + SSH:** instale Tailscale nos dois PCs e use Remote-SSH no Cursor (ver [VPN_ACESSO_SSH_CASA.md](VPN_ACESSO_SSH_CASA.md)).
- **Chrome Remote Desktop / TeamViewer:** acesse a tela do PC da empresa e use o Cursor direto lá.

---

**Arquivos relacionados:** [VPN_ACESSO_SSH_CASA.md](VPN_ACESSO_SSH_CASA.md) | [CURSOR_CASA_PC_EMPRESA.md](CURSOR_CASA_PC_EMPRESA.md) | [DOCUMENTACAO_NEXCORE_COMPLETA.md](DOCUMENTACAO_NEXCORE_COMPLETA.md)
