# Usar Cursor em casa para desenvolver no NexCore (PC da empresa)

Você quer: **Cursor no PC de casa** → acessar e editar o **projeto NexCore** que está no **PC da empresa**.

O Cursor (como o VS Code) consegue fazer isso com **Remote - SSH**: você conecta por SSH no PC da empresa e abre a pasta do projeto; o Cursor passa a editar os arquivos **diretamente na máquina da empresa**.

---

## O que precisa estar pronto

| Onde | O que |
|------|--------|
| **PC da empresa** | Projeto NexCore (D:\NOVO ERP, WSL/bench), **SSH ativo** e **acessível** de fora (VPN, Tailscale ou rede local quando você estiver na empresa). |
| **PC de casa** | Cursor instalado, extensão **Remote - SSH** (ou uso do recurso nativo de SSH do Cursor). |

---

## Passo 1: No PC da empresa – deixar o SSH acessível

### 1.1 Se o projeto está no **Windows** (D:\NOVO ERP)

O Cursor costuma conectar em **Windows** via **Remote - SSH** usando o **OpenSSH Server** do Windows.

1. No **PC da empresa** (Windows):
   - **Configurações** → **Aplicativos** → **Recursos opcionais** → **Adicionar um recurso**.
   - Procure **Servidor OpenSSH** (ou **OpenSSH Server**) e instale.
2. Inicie o serviço:
   - **Serviços** (services.msc) → procure **OpenSSH SSH Server** → Iniciar e definir como Automático.
   - Ou no PowerShell (como Admin): `Start-Service sshd`
3. Firewall: libere a porta **22** para conexões de entrada (ou use a regra que o Windows cria ao instalar o OpenSSH Server).

**Usuário para SSH:** use a conta de **Windows** com que você faz login no PC da empresa (ex.: `GERENCIA-TOPONET` ou o usuário que você usa). A senha é a senha de login do Windows.

### 1.2 Se você vai desenvolver **dentro do WSL** (bench no Ubuntu)

Aí você tem duas opções:

**Opção A – Conectar no Windows e abrir pasta do WSL no Cursor**  
- No Cursor (em casa) você conecta por SSH no **Windows** (como acima).  
- Depois, no Cursor, abra a pasta do projeto: ela pode ser `D:\NOVO ERP` no Windows, ou você pode abrir a pasta do WSL (ex.: `\\wsl$\Ubuntu\home\nexcore\nexcore-bench`) pelo explorador do Cursor. Assim você edita no Windows/WSL e o código fica na máquina da empresa.

**Opção B – Conectar direto no WSL (SSH no Ubuntu)**  
- No **PC da empresa**, no Ubuntu (WSL): instale e inicie o SSH no WSL (ver [ACESSO_SSH_PROJETO.md](ACESSO_SSH_PROJETO.md)).  
- O problema: de **casa**, o seu PC normalmente não “vê” o WSL diretamente; você acessa o **IP do Windows** e a porta 22 do Windows. O OpenSSH do Windows pode encaminhar para o WSL ou você usa no Cursor o recurso “Connect to WSL” **depois** de já conectado ao Windows (depende da versão do Cursor/VS Code).  
- Na prática, o caminho mais simples é: **conectar no Windows (Passo 1.1)** e no Cursor abrir a pasta `D:\NOVO ERP` (e, se quiser, a pasta do bench no WSL, se o Cursor mostrar `\\wsl$\...`).

Recomendação: **conectar no Windows** e abrir a pasta do projeto em `D:\NOVO ERP`. Os arquivos de documentação e do tema ficam aí. O bench em WSL você roda quando estiver com terminal no PC da empresa (ou via SSH no Windows e aí abrir terminal WSL).

---

## Passo 2: Como o PC de casa “enxerga” o PC da empresa

Você precisa que o **PC de casa** consiga alcançar o **PC da empresa** na rede. Opções:

| Situação | O que fazer |
|----------|-------------|
| **Você está na empresa (mesma rede)** | Use o **IP local** do PC da empresa (ex.: 192.168.1.50). No Cursor: SSH para `usuario@192.168.1.50`. |
| **Você está em casa e a empresa tem VPN** | Conecte na **VPN da empresa**; depois use o IP do PC da empresa na rede interna (o que a VPN te der). No Cursor: SSH para `usuario@IP_DO_PC_NA_REDE`. |
| **Você está em casa e NÃO tem VPN** | Precisaria de algo como **Tailscale** (ou similar) nos dois PCs: instala no PC da empresa e no de casa; os dois ganham um “IP de rede virtual” e você faz SSH para o PC da empresa por esse IP. Ou a empresa expor o PC via port forwarding (geralmente não recomendado por segurança). |

**Resumo:** o Cursor em casa só consegue conectar no PC da empresa se existir um “caminho” de rede (rede local, VPN ou Tailscale).

---

## Passo 3: No Cursor no PC de casa – conectar no PC da empresa

1. **Abra o Cursor** no PC de casa.
2. **Remote SSH:**
   - Atalho: `Ctrl+Shift+P` (ou `Cmd+Shift+P` no Mac).
   - Digite: **Remote-SSH: Connect to Host...** (ou “Connect to Host”).
   - Se pedir, escolha **Add New SSH Host...**.
3. **Comando de conexão:**
   ```text
   ssh USUARIO_WINDOWS@IP_DO_PC_DA_EMPRESA
   ```
   Exemplo: `ssh GERENCIA-TOPONET@192.168.1.50`  
   (Substitua pelo usuário do Windows no PC da empresa e pelo IP que você usa: local, VPN ou Tailscale.)
4. Escolha o arquivo de config (ex.: `C:\Users\...\.ssh\config`) para salvar o host, se perguntado.
5. Na primeira vez, vai pedir a **senha do usuário Windows** do PC da empresa. Digite e confirme.
6. O Cursor abre uma **nova janela** conectada ao PC da empresa.
7. **Abrir a pasta do projeto:**
   - **File → Open Folder** (ou Arquivo → Abrir Pasta).
   - Navegue até **D:\NOVO ERP** (ou `D:\NOVO ERP`) e selecione.
   - Confirme.

A partir daí, você edita os arquivos **no PC da empresa** pelo Cursor no PC de casa. Tudo que você salva fica na máquina da empresa.

---

## Passo 4: Rodar o bench (WSL) quando estiver conectado de casa

Com o Cursor conectado por SSH no **Windows** da empresa:

1. No Cursor, abra o **terminal integrado** (Terminal → New Terminal).
2. O terminal pode abrir no PowerShell do Windows. Para usar o WSL:
   - Digite: `wsl` e Enter.
   - Depois: `cd ~/nexcore-bench && bench start`.
3. Assim o servidor sobe no PC da empresa. No navegador **do PC de casa**, acesse:
   - `http://IP_DO_PC_DA_EMPRESA:8000`
   - (O IP é o mesmo que você usou no SSH; precisa liberar a porta 8000 no firewall do PC da empresa se ainda não estiver liberada.)

Se o Cursor permitir abrir terminal direto no WSL (ex.: “Terminal: Select Default Profile” → WSL), você pode escolher WSL e já rodar `cd ~/nexcore-bench && bench start` sem digitar `wsl`.

---

## Resumo em 4 pontos

1. **PC da empresa:** instalar e ativar **OpenSSH Server** no Windows; liberar porta 22 (e 8000 se for acessar o NexCore pelo navegador de casa).
2. **Rede:** garantir que o PC de casa alcança o PC da empresa (IP local, VPN da empresa ou Tailscale).
3. **Cursor em casa:** **Remote-SSH: Connect to Host** → `ssh usuario@IP_PC_EMPRESA` → abrir pasta **D:\NOVO ERP**.
4. **Bench:** no terminal do Cursor (conectado ao PC da empresa), usar `wsl` e depois `cd ~/nexcore-bench && bench start`; acessar em casa em `http://IP_PC_EMPRESA:8000`.

---

## Dica: arquivo de config SSH (opcional)

No PC de casa, em `~/.ssh/config` (Linux/Mac) ou `C:\Users\SEU_USUARIO\.ssh\config` (Windows), você pode colocar:

```text
Host nexcore-empresa
    HostName IP_DO_PC_DA_EMPRESA
    User GERENCIA-TOPONET
```

Aí no Cursor você só escolhe **Connect to Host** → **nexcore-empresa** em vez de digitar o comando todo.

---

**Arquivos relacionados:** [ACESSO_SSH_PROJETO.md](ACESSO_SSH_PROJETO.md) | [DOCUMENTACAO_NEXCORE_COMPLETA.md](DOCUMENTACAO_NEXCORE_COMPLETA.md)
