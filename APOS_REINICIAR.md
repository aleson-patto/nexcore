# 🔄 APÓS REINICIAR O COMPUTADOR

**Data:** 04/02/2026  
**Status:** Bench criado ✅ - Próximo: criar site e apps

---

## ✅ O QUE JÁ FOI FEITO

- ✅ WSL2 instalado via `wsl --install`
- ✅ Ubuntu instalado via `wsl --install`
- ✅ Computador reiniciado
- ✅ Ubuntu configurado (usuário: nexcore, senha: nexcore123)
- ✅ Sistema atualizado (`sudo apt update && sudo apt upgrade -y`)
- ✅ PostgreSQL 16 instalado e ativo (senha: nexcore123, banco: nexcore_db)
- ✅ Frappe Bench instalado (pipx) e uv instalado
- ✅ Bench criado em `~/nexcore-bench` (ou `~/NOVO_ERP/nexcore-bench`)
- ✅ Estrutura base do projeto criada
- ✅ Documentação completa disponível

---

## 🚀 O QUE FAZER AGORA – ETAPA 3: DEPENDÊNCIAS DO FRAPPE

**✅ STATUS:** PostgreSQL instalado e ativo!

**Credenciais:** Ubuntu `nexcore` / `nexcore123` | PostgreSQL `postgres` / `nexcore123` | DB: `nexcore_db`

---

### **PASSO 1: Conferir banco nexcore_db (se ainda não criou)**

```bash
sudo -u postgres createdb nexcore_db
```
*(Se já existir, vai aparecer "already exists" – pode ignorar.)*

---

### **PASSO 2: Instalar dependências do sistema**

No terminal do Ubuntu:

```bash
sudo apt install -y \
    python3-pip \
    python3-dev \
    python3-venv \
    python3-setuptools \
    python3-wheel \
    redis-server \
    git \
    curl \
    wget \
    libffi-dev \
    libssl-dev \
    libpq-dev \
    build-essential \
    libmariadb-dev
```

**Tempo:** ~5–10 minutos

---

### **PASSO 3: Instalar Node.js via NVM**

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install 18
nvm use 18
nvm alias default 18
node --version
npm --version
```

---

### **PASSO 4: Instalar Yarn**

```bash
npm install -g yarn
yarn --version
```

---

### **Depois**

Seguir ETAPA 4 abaixo: instalar Frappe Bench com **pipx** (Ubuntu 24 não permite `pip install` direto).

---

## 🔧 ETAPA 4: INSTALAR FRAPPE BENCH (com pipx)

No Ubuntu 24 o Python é "externally managed"; use **pipx** em vez de `pip install`.

### **PASSO 1: Instalar pipx**

```bash
sudo apt install -y pipx
pipx ensurepath
source ~/.bashrc
```

### **PASSO 2: Instalar Frappe Bench**

```bash
pipx install frappe-bench
```

*(~2–3 min)*

### **PASSO 3: Verificar**

```bash
bench --version
```

Deve mostrar algo como `bench 5.x.x`.

### **PASSO 4: Instalar uv (obrigatório para bench 5.29)**

O Frappe Bench 5.29 usa `uv` para criar o ambiente. Instale antes do `bench init`:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
source ~/.bashrc
uv --version
```

### **PASSO 5: Criar o bench (no Linux, não em D:)**

**Importante:** Não crie o bench em `/mnt/d/` (disco Windows). Use o sistema de arquivos do Linux para evitar "Operation not permitted".

```bash
cd ~
bench init nexcore-bench --frappe-branch version-15 --python python3
```

Ou, se quiser uma pasta dedicada no home:

```bash
mkdir -p ~/NOVO_ERP
cd ~/NOVO_ERP
bench init nexcore-bench --frappe-branch version-15 --python python3
```

**Atenção:** pode levar **15–20 minutos**. Não feche o terminal.

---

## 🌐 ETAPA 6: CRIAR SITE E APPS (próximo passo)

Bench está em `~/nexcore-bench` (ou `~/NOVO_ERP/nexcore-bench`).

### **PASSO 1: Garantir PostgreSQL ativo e entrar no bench**

```bash
sudo service postgresql start
cd ~/nexcore-bench
# ou: cd ~/NOVO_ERP/nexcore-bench
```

### **PASSO 2: Criar o site com PostgreSQL**

```bash
bench new-site nexcore.localhost \
    --db-type postgres \
    --db-host localhost \
    --db-port 5432 \
    --db-name nexcore_db \
    --db-root-username postgres \
    --db-root-password nexcore123 \
    --admin-password admin123
```

*(Se pedir senha do Administrator do site, use: `admin123`.)*

### **PASSO 3: Usar o site e criar os apps**

```bash
bench use nexcore.localhost
bench new-app nexcore
bench new-app nexisp
bench new-app nexmind
bench new-app nexstore
bench new-app nextalk
bench new-app nexflow
```

*(Em cada `new-app`, pode dar Enter para aceitar os padrões.)*

### **PASSO 4: Instalar os apps no site**

```bash
bench --site nexcore.localhost install-app nexcore
bench --site nexcore.localhost install-app nexisp
bench --site nexcore.localhost install-app nexmind
bench --site nexcore.localhost install-app nexstore
bench --site nexcore.localhost install-app nextalk
bench --site nexcore.localhost install-app nexflow
```

### **PASSO 5: Iniciar o servidor**

```bash
bench start
```

Acesse: **http://localhost:8000** — usuário: `Administrator`, senha: `admin123`.

---

## 📋 COMANDOS RÁPIDOS

### **Verificar WSL:**
```powershell
wsl --list --verbose
```

### **Abrir Ubuntu:**
```powershell
wsl
```

### **Atualizar Sistema (dentro do Ubuntu):**
```bash
sudo apt update && sudo apt upgrade -y
```

---

## 📖 DOCUMENTAÇÃO DE REFERÊNCIA

- **GUIA_COMPLETO_INSTALACAO.md** - Guia passo a passo completo
- **PROXIMO_PASSO.md** - Próximos passos detalhados
- **MEMORIA_ATIVIDADES.md** - Histórico completo

---

## ⚠️ LEMBRETES IMPORTANTES

1. ✅ WSL2 já está instalado
2. ✅ Ubuntu já está instalado
3. ✅ Computador foi reiniciado
4. ✅ Ubuntu configurado (usuário: nexcore, senha: nexcore123)
5. ✅ Sistema atualizado
6. ✅ PostgreSQL instalado e configurado
7. ⏳ **Instalar dependências do Frappe** (comandos acima)
8. ⏳ Depois instalar Frappe Bench e criar bench/apps

---

## 🎯 CHECKLIST ATUAL

- [x] WSL2 instalado
- [x] Ubuntu instalado
- [x] Computador reiniciado
- [x] Ubuntu configurado (usuário: nexcore, senha: nexcore123)
- [x] Sistema atualizado
- [x] PostgreSQL instalado e ativo
- [x] PostgreSQL configurado (senha nexcore123, banco nexcore_db)
- [ ] **Instalar dependências do Frappe** (pacotes, NVM, Node 18, Yarn)
- [ ] Instalar Frappe Bench
- [ ] Criar bench e apps
- [ ] Configurar e iniciar sistema

---

**Status:** 🟢 PostgreSQL instalado ✅ - Próximo: ETAPA 3 (dependências do Frappe)

**Credenciais:** Ubuntu `nexcore`/`nexcore123` | PostgreSQL `postgres`/`nexcore123` | DB `nexcore_db`

**Próxima ação:** No Ubuntu, executar os comandos da ETAPA 3 acima.
