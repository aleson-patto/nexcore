# Acesso ao projeto NexCore (terminal e SSH)

O projeto NexCore usa **Windows** (pasta do projeto) e **WSL/Ubuntu** (bench Frappe). Dependendo do que você quer, o “acesso” é diferente.

---

## 1. Trabalhar no projeto no seu próprio PC (sem SSH)

Você não precisa de SSH para usar o projeto na sua máquina.

### Abrir o terminal do Ubuntu (WSL)

- **No Windows:** abra o **Ubuntu** pelo menu Iniciar (ou digite `wsl` no PowerShell/Prompt).
- Ou no VS Code/Cursor: **Terminal → New Terminal** e escolha o perfil **WSL / Ubuntu**.

Depois:

```bash
cd ~/nexcore-bench
bench start
```

Para só abrir um shell no WSL a partir do Windows (sem SSH):

```bash
wsl -d Ubuntu
# ou
wsl
```

---

## 2. Acessar o projeto via SSH (de outro computador para este PC)

Se você quer **entrar por SSH de outro PC** na máquina onde está o WSL/bench:

### 2.1 Habilitar SSH no WSL (Ubuntu)

No **terminal do Ubuntu (WSL)** na sua máquina:

```bash
sudo apt update
sudo apt install -y openssh-server
sudo service ssh start
```

Para o SSH subir sempre que o WSL iniciar (opcional), adicione no `~/.bashrc`:

```bash
echo "sudo service ssh start" >> ~/.bashrc
```

### 2.2 Descobrir o IP do Windows (onde o WSL está)

No **PowerShell** ou **Prompt** no Windows:

```bash
ipconfig
```

Procure o endereço IPv4 do adaptador **Ethernet** ou **Wi-Fi** (ex.: 192.168.1.10). O WSL costuma usar a mesma rede que o Windows.

### 2.3 Conectar por SSH de outro PC

No **outro computador** (Linux, Mac ou outro Windows com cliente SSH):

```bash
ssh nexcore@IP_DO_SEU_PC
```

Exemplo: `ssh nexcore@192.168.1.10`  
Senha: a do usuário **nexcore** no Ubuntu (ex.: nexcore123).

Depois de logar, você cai no Ubuntu (WSL). Aí:

```bash
cd ~/nexcore-bench
bench start
```

**Observação:** a porta padrão do SSH é **22**. Se o Windows tiver firewall, pode ser preciso liberar a porta 22 para conexões de entrada. O bench usa a porta **8000** (HTTP); se quiser acessar o sistema pelo navegador a partir de outro PC, use `http://IP_DO_SEU_PC:8000` (e libere a porta 8000 no firewall se necessário).

---

## 3. Projeto no futuro em um servidor (VPS/cloud)

Quando o NexCore estiver instalado em um **servidor remoto** (VPS, cloud, etc.):

```bash
ssh usuario@IP_OU_DOMINIO_DO_SERVIDOR
```

Exemplo: `ssh nexcore@meuservidor.com.br`  
O usuário e o IP/domínio serão os configurados no servidor. Dentro do servidor, o bench ficará em algo como `~/nexcore-bench` (conforme a instalação feita lá).

---

## Resumo rápido

| Situação | O que fazer |
|----------|-------------|
| **Usar o projeto no seu PC** | Abrir **Ubuntu (WSL)** → `cd ~/nexcore-bench` → `bench start`. Não precisa SSH. |
| **Entrar no seu PC de outro computador** | Instalar e iniciar **openssh-server** no WSL; do outro PC: `ssh nexcore@IP_DO_SEU_PC`. |
| **Projeto em servidor remoto** | `ssh usuario@ip_ou_dominio` (dados fornecidos por quem configurou o servidor). |

---

**Credenciais (lembrete):** usuário Ubuntu no WSL = **nexcore**, senha = **nexcore123** (desenvolvimento). Em produção, use usuário e senha fortes e preferencialmente chave SSH em vez de senha.
