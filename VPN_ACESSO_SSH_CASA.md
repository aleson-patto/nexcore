# VPN e outras formas de acessar o projeto NexCore de casa

Você está **em casa** e quer acessar o projeto **NOVO ERP** (NexCore) que está no **PC da empresa**. Abaixo: alternativas **sem VPN** (mais simples) e, em seguida, VPN (Tailscale/WireGuard) + SSH.

---

## Jeitos mais simples (sem VPN nem SSH)

### 1. Cursor / VS Code – Remote Tunnels (o mais fácil)

Você **não** precisa de VPN nem configurar SSH. O Cursor (e o VS Code) têm o recurso **Remote Tunnels**:

- **No PC da empresa:** abra o Cursor, abra a pasta do projeto (D:\NOVO ERP). No menu ou na paleta de comandos (**Ctrl+Shift+P**), procure por **“Turn on Remote Tunnel”** ou **“Remote Tunnels: Turn on Tunnel”**. O Cursor gera um **link** (ex.: `https://vscode.dev/tunnel/...` ou um código).
- **No PC de casa:** abra o **mesmo link** no navegador (ou no Cursor, se pedir para abrir no app). Você entra na sessão remota e edita os arquivos **diretamente no PC da empresa**. Não precisa instalar VPN, nem abrir porta no roteador.

Requisito: o PC da empresa precisa estar **ligado** e o Cursor com o tunnel **ativo**. Se o Cursor tiver essa opção (depende da versão), é muitas vezes o caminho mais rápido.

### 2. Git – trabalhar em cópia em casa e sincronizar

- Coloque o projeto em um repositório (GitHub, GitLab, Bitbucket ou outro).
- **Na empresa:** faça commit e push das alterações.
- **Em casa:** clone ou pull do repositório, edite no Cursor no seu PC, depois commit e push.
- **Na empresa:** dê pull para trazer o que você fez em casa.

**Vantagem:** não depende de o PC da empresa estar ligado; você trabalha em uma cópia local em casa.  
**Limite:** o **bench** (servidor NexCore) só roda onde estiver instalado (WSL na empresa). Em casa você edita código e documentação; para testar “rodando”, precisa estar na empresa ou ter um bench também em casa.

### 3. Área de trabalho remota (RDP / Chrome Remote Desktop / TeamViewer)

- Instale no PC da empresa **Chrome Remote Desktop**, **TeamViewer** ou **AnyDesk** (ou use RDP do Windows, se a empresa permitir).
- De casa, você abre o app ou o navegador e “entra” na tela do PC da empresa. Aí usa o Cursor (ou qualquer programa) como se estivesse na empresa.

**Vantagem:** você vê exatamente a tela da empresa; não precisa configurar VPN nem SSH.  
**Requisito:** PC da empresa ligado e programa de acesso remoto rodando (ou RDP liberado).

---

## Resumo: qual jeito usar?

| Jeito | Quando usar |
|-------|-------------|
| **Remote Tunnels (Cursor)** | Quer editar no Cursor em casa, sem VPN/SSH; PC da empresa pode ficar ligado com o tunnel ativo. |
| **Git** | Quer programar em casa em uma cópia do projeto e só sincronizar (push/pull); não precisa acessar o PC da empresa. |
| **Chrome Remote / TeamViewer / AnyDesk** | Quer “ver” a tela da empresa e usar qualquer programa de lá, sem configurar rede. |
| **Tailscale + SSH** | Quer acesso por SSH (terminal + Cursor Remote-SSH) com uma rede privada estável entre os dois PCs. |
| **WireGuard** | Prefere VPN clássica e tem como abrir porta no roteador (ou usar VPS). |

Se “o melhor” para você for **não mexer em VPN**: tente primeiro **Remote Tunnels** no Cursor ou **Git** para trabalhar em cópia em casa.

---

## VPN: Tailscale + SSH (se quiser esse caminho)

Se você preferir usar **VPN** e **SSH** mesmo assim, a opção mais simples é o **Tailscale** (não exige abrir portas no roteador).

### Opção A: Tailscale (zero config)

Tailscale cria uma VPN entre seus dispositivos. Você instala no **PC da empresa** e no **PC de casa**; os dois ganham um IP (ex.: 100.x.x.x) e passam a se enxergar. Não precisa configurar roteador nem firewall da empresa (além do que a instalação pedir).

### No PC da empresa (onde está o NexCore)

1. Acesse **https://tailscale.com** e crie uma conta (ou use Google/GitHub).
2. Baixe o instalador do Tailscale para **Windows**:  
   https://tailscale.com/download/windows
3. Instale e faça login com sua conta. O PC da empresa entra na sua “rede Tailscale”.
4. Anote o **nome da máquina** ou o **IP Tailscale** desse PC (aparece no painel do Tailscale ou ao passar o mouse no ícone da bandeja). O IP será algo como **100.64.x.x** ou **100.101.x.x**.

### No PC de casa

1. Baixe e instale o Tailscale para Windows (ou o sistema que você usa):  
   https://tailscale.com/download
2. Instale e faça **login com a mesma conta** que usou no PC da empresa.
3. Os dois PCs passam a estar na mesma rede Tailscale.

### Testar e usar SSH de casa

1. No **PC de casa**, abra o **PowerShell** ou **Prompt**.
2. Teste o ping (substitua pelo IP ou nome do PC da empresa que aparece no Tailscale):
   ```bash
   ping 100.64.x.x
   ```
   (Ou use o nome da máquina, ex.: `ping nome-do-pc-da-empresa`.)
3. Conectar por SSH:
   ```bash
   ssh USUARIO_WINDOWS@100.64.x.x
   ```
   Exemplo: `ssh GERENCIA-TOPONET@100.64.123.45`  
   Use a **senha do usuário Windows** do PC da empresa (e garanta que o OpenSSH Server está instalado e rodando no PC da empresa – ver [CURSOR_CASA_PC_EMPRESA.md](CURSOR_CASA_PC_EMPRESA.md)).

### No Cursor (em casa)

1. **Ctrl+Shift+P** → **Remote-SSH: Connect to Host...**
2. Use o **IP Tailscale** do PC da empresa (ex.: `ssh GERENCIA-TOPONET@100.64.x.x`).
3. Depois de conectado: **File → Open Folder** → **D:\NOVO ERP**.

Assim você usa a “VPN” (Tailscale) + SSH para trabalhar no projeto de casa.

---

## Opção 2: WireGuard (VPN “clássica”)

Se você preferir uma VPN tradicional (WireGuard), precisa de um dos dois cenários:

- **A)** Instalar o WireGuard no **PC da empresa** como servidor e **abrir uma porta (ex.: 51820 UDP)** no roteador da empresa, encaminhando para o IP do PC da empresa; no PC de casa você usa o WireGuard como cliente e aponta para o IP público da empresa.  
- **B)** Criar um **servidor WireGuard na nuvem** (VPS) e fazer os dois PCs se conectarem a ele; aí a comunicação entre eles passa pelo VPS.

O **A** exige acesso ao roteador da empresa e um IP público fixo ou DynDNS. O **B** exige alugar um VPS. Por isso, para “só quero acessar o projeto por SSH de casa”, o **Tailscale** costuma ser mais rápido.

Se quiser seguir com WireGuard mesmo assim, resumo mínimo:

### WireGuard no PC da empresa (servidor)

1. Baixe o WireGuard para Windows: https://www.wireguard.com/install/
2. Crie um par de chaves (no app: Add Tunnel → Generate Key Pair).
3. Configure o tunnel com um endereço de rede para este PC (ex.: 10.0.0.1/24) e a porta (ex.: 51820).
4. No roteador da empresa: encaminhe **UDP 51820** para o IP local do PC da empresa.
5. No tunnel, em **Peer**, você vai colocar a chave pública e o IP do PC de casa (ou 0.0.0.0/0 para aceitar de qualquer lugar).

### WireGuard no PC de casa (cliente)

1. Instale o WireGuard e crie outro tunnel (cliente).
2. Endereço do cliente: ex.: 10.0.0.2/24.
3. Peer: chave pública do servidor (PC da empresa), endpoint = IP público da empresa + porta 51820.

Depois de conectado, no PC de casa o PC da empresa fica acessível pelo IP da VPN (ex.: 10.0.0.1). Aí você usa:  
`ssh USUARIO@10.0.0.1` (e no Cursor, Remote-SSH para esse IP).

---

## Resumo prático

| Objetivo | Recomendação |
|----------|----------------|
| **Criar uma VPN para acessar SSH o projeto NexCore de casa** | Instalar **Tailscale** no PC da empresa e no PC de casa, mesma conta. Depois: SSH para o **IP Tailscale** do PC da empresa (ex.: `ssh usuario@100.64.x.x`) e no Cursor usar Remote-SSH com esse IP e abrir **D:\NOVO ERP**. |
| Não quer usar serviço de terceiros | Montar **WireGuard** (servidor no PC da empresa + encaminhamento de porta no roteador, ou VPS no meio). |

---

## Checklist rápido (Tailscale + SSH)

- [ ] Conta em https://tailscale.com  
- [ ] Tailscale instalado e logado no **PC da empresa**  
- [ ] Tailscale instalado e logado no **PC de casa** (mesma conta)  
- [ ] OpenSSH Server instalado e rodando no **PC da empresa**  
- [ ] Anotar o **IP Tailscale** do PC da empresa (bandeja ou painel Tailscale)  
- [ ] De casa: `ssh USUARIO@IP_TAILSCALE_PC_EMPRESA`  
- [ ] No Cursor: Remote-SSH com esse IP → Open Folder **D:\NOVO ERP**

---

**Arquivos relacionados:** [CURSOR_CASA_PC_EMPRESA.md](CURSOR_CASA_PC_EMPRESA.md) | [ACESSO_SSH_PROJETO.md](ACESSO_SSH_PROJETO.md) | [DOCUMENTACAO_NEXCORE_COMPLETA.md](DOCUMENTACAO_NEXCORE_COMPLETA.md)
