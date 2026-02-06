# 📖 GUIA COMPLETO DE INSTALAÇÃO - NEXCORE

**Instalação passo a passo com todos os detalhes**

---

## 🎯 OBJETIVO

Instalar o sistema NEXCORE completo no Windows usando WSL2, PostgreSQL e Frappe Framework.

---

## 📋 PRÉ-REQUISITOS

### **Software Necessário:**
- ✅ Windows 10/11 (64-bit)
- ✅ Acesso de Administrador
- ✅ Conexão com Internet
- ✅ Pelo menos 20GB de espaço livre

### **Tempo Total Estimado:** 45-60 minutos

---

## 🚀 ETAPA 1: INSTALAR WSL2 E UBUNTU

### **1.1 Verificar se WSL2 está instalado**

Abra PowerShell como **Administrador** e execute:

```powershell
wsl --status
```

**Se aparecer erro ou "WSL não está instalado":**

### **1.2 Instalar WSL2**

```powershell
# Instalar WSL2
wsl --install

# Ou especificar Ubuntu
wsl --install -d Ubuntu-22.04
```

**⚠️ IMPORTANTE:** Após instalar, você precisará **REINICIAR O COMPUTADOR**.

### **1.3 Verificar instalação**

Após reiniciar, abra PowerShell novamente:

```powershell
# Verificar versão do WSL
wsl --version

# Listar distribuições instaladas
wsl --list --verbose
```

**Resultado esperado:**
```
  NAME            STATE           VERSION
* Ubuntu-22.04    Running         2
```

### **1.4 Configurar Ubuntu (primeira vez)**

Na primeira execução, o Ubuntu pedirá:
- **Usuário:** (crie um usuário)
- **Senha:** (crie uma senha)

**Anote essas informações!**

---

## 🗄️ ETAPA 2: INSTALAR POSTGRESQL

### **2.1 Abrir Ubuntu no WSL2**

```powershell
wsl
```

Ou abra "Ubuntu" no menu Iniciar.

### **2.2 Atualizar sistema**

```bash
sudo apt update
sudo apt upgrade -y
```

**Tempo:** 5-10 minutos

### **2.3 Instalar PostgreSQL**

```bash
sudo apt install -y postgresql postgresql-contrib
```

**Tempo:** 2-3 minutos

### **2.4 Iniciar PostgreSQL**

```bash
sudo service postgresql start
```

### **2.5 Configurar PostgreSQL**

```bash
# Alterar senha do usuário postgres
sudo -u postgres psql -c "ALTER USER postgres PASSWORD 'nexcore123';"

# Criar banco de dados
sudo -u postgres createdb nexcore_db

# Verificar instalação
sudo -u postgres psql -c "\l"
```

**Senha configurada:** `nexcore123` (alterar depois em produção)

### **2.6 Verificar se está rodando**

```bash
sudo service postgresql status
```

**Deve mostrar:** `active (running)`

---

## 🐍 ETAPA 3: INSTALAR DEPENDÊNCIAS DO FRAPPE

### **3.1 Instalar dependências do sistema**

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

**Tempo:** 5-10 minutos

### **3.2 Instalar Node.js via NVM**

```bash
# Baixar e instalar NVM
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# Recarregar configuração
source ~/.bashrc

# Instalar Node.js 18
nvm install 18
nvm use 18
nvm alias default 18

# Verificar instalação
node --version
npm --version
```

**Versões esperadas:**
- Node.js: v18.x.x
- npm: 9.x.x ou superior

### **3.3 Instalar Yarn**

```bash
npm install -g yarn

# Verificar
yarn --version
```

---

## 📦 ETAPA 4: INSTALAR FRAPPE BENCH

**Nota:** No Ubuntu 24 o Python é "externally managed" (PEP 668). Use **pipx** em vez de `pip install`.

### **4.1 Instalar pipx**

```bash
sudo apt install -y pipx
pipx ensurepath
source ~/.bashrc
```

### **4.2 Instalar Frappe Bench**

```bash
pipx install frappe-bench
```

**Tempo:** 2-3 minutos

### **4.3 Verificar**

```bash
bench --version
```

**Versão esperada:** bench 5.x.x ou superior

### **4.4 Instalar uv (obrigatório para bench 5.29+)**

O bench usa `uv` para criar o ambiente virtual. Instale antes do `bench init`:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
source ~/.bashrc
uv --version
```

---

## 🏗️ ETAPA 5: CRIAR BENCH E APPS

### **5.1 Onde criar o bench**

**Importante:** Crie o bench no sistema de arquivos do **Linux** (ex.: `~` ou `~/NOVO_ERP`), **não** em `/mnt/d/` (disco Windows). Em NTFS o WSL pode dar "Operation not permitted" ao criar o ambiente virtual.

```bash
cd ~
# ou: mkdir -p ~/NOVO_ERP && cd ~/NOVO_ERP
```

### **5.2 Criar bench**

```bash
bench init nexcore-bench --frappe-branch version-15 --python python3
```

**⚠️ ATENÇÃO:** Isso pode levar **15-20 minutos** na primeira vez!

**O que está acontecendo:**
- Clonando repositório do Frappe
- Instalando dependências Python
- Instalando dependências Node.js
- Compilando assets

### **5.3 Entrar no bench**

```bash
cd nexcore-bench
```

### **5.4 Criar apps**

```bash
# Criar app nexcore (Control Plane)
bench new-app nexcore

# Criar app nexisp (ERP ISP)
bench new-app nexisp

# Criar app nexmind (IA)
bench new-app nexmind

# Criar app nexstore (E-Commerce)
bench new-app nexstore

# Criar app nextalk (Comunicação)
bench new-app nextalk

# Criar app nexflow (Automação)
bench new-app nexflow
```

**Para cada app, você precisará responder:**
- **App Name:** (deixe o padrão, apenas Enter)
- **App Title:** (deixe o padrão, apenas Enter)
- **App Description:** (deixe o padrão, apenas Enter)
- **App Publisher:** (deixe o padrão, apenas Enter)
- **App Email:** (deixe o padrão, apenas Enter)
- **App License:** (deixe o padrão, apenas Enter)

**Tempo:** 5-10 minutos para todos os apps

### **5.5 Verificar apps criados**

```bash
ls apps/
```

**Deve mostrar:**
```
frappe
nexcore
nexisp
nexmind
nexstore
nextalk
nexflow
```

---

## ⚙️ ETAPA 6: CONFIGURAR POSTGRESQL NO BENCH

### **6.1 Configurar conexão com PostgreSQL**

```bash
# Configurar variáveis globais
bench set-config -g db_host localhost
bench set-config -g db_port 5432
bench set-config -g db_name nexcore_db
bench set-config -g db_user postgres
bench set-config -g db_password nexcore123
```

### **6.2 Verificar configuração**

```bash
bench get-config
```

---

## 🌐 ETAPA 7: CRIAR SITE E INSTALAR APPS

### **7.1 Criar site**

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

**Durante a criação, você precisará:**
- **MySQL Root Password:** (pressione Enter, não é necessário)
- **Administrator Password:** `admin123` (já configurado)

**Tempo:** 5-10 minutos

### **7.2 Instalar apps no site**

```bash
# Instalar app nexcore
bench --site nexcore.localhost install-app nexcore

# Instalar app nexisp
bench --site nexcore.localhost install-app nexisp

# Instalar app nexmind
bench --site nexcore.localhost install-app nexmind

# Instalar app nexstore
bench --site nexcore.localhost install-app nexstore

# Instalar app nextalk
bench --site nexcore.localhost install-app nextalk

# Instalar app nexflow
bench --site nexcore.localhost install-app nexflow
```

**Tempo:** 10-15 minutos para todos os apps

### **7.3 Migrar banco de dados**

```bash
bench --site nexcore.localhost migrate
```

**Tempo:** 2-3 minutos

---

## 🚀 ETAPA 8: INICIAR SISTEMA

### **8.1 Iniciar servidor de desenvolvimento**

```bash
bench start
```

**Ou em modo produção:**

```bash
bench serve --port 8000
```

### **8.2 Acessar sistema**

Abra o navegador e acesse:

**URL:** http://localhost:8000

**Credenciais:**
- **Usuário:** Administrator
- **Senha:** admin123

---

## 📝 RESUMO DAS CREDENCIAIS

### **PostgreSQL:**
- **Usuário:** postgres
- **Senha:** nexcore123
- **Database:** nexcore_db
- **Host:** localhost
- **Porta:** 5432

### **NexCore (Sistema):**
- **URL:** http://localhost:8000
- **Usuário:** Administrator
- **Senha:** admin123

**⚠️ IMPORTANTE:** Altere essas senhas em produção!

---

## 🔧 COMANDOS ÚTEIS

### **Iniciar PostgreSQL:**
```bash
sudo service postgresql start
```

### **Parar PostgreSQL:**
```bash
sudo service postgresql stop
```

### **Reiniciar PostgreSQL:**
```bash
sudo service postgresql restart
```

### **Ver logs do bench:**
```bash
bench --site nexcore.localhost logs
```

### **Atualizar bench:**
```bash
bench update
```

### **Criar backup:**
```bash
bench --site nexcore.localhost backup
```

---

## ⚠️ PROBLEMAS COMUNS

### **Erro: "WSL não está instalado"**
- Execute: `wsl --install` como Administrador
- Reinicie o computador

### **Erro: "PostgreSQL não inicia"**
- Verifique: `sudo service postgresql status`
- Reinicie: `sudo service postgresql restart`

### **Erro: "bench: comando não encontrado"**
- Adicione ao PATH: `export PATH="$HOME/.local/bin:$PATH"`
- Recarregue: `source ~/.bashrc`

### **Erro: "Node.js não encontrado"**
- Instale via NVM: `nvm install 18`
- Use: `nvm use 18`

### **Erro: "Porta 8000 já em uso"**
- Use outra porta: `bench serve --port 8001`
- Ou pare o processo que está usando a porta

---

## ✅ CHECKLIST DE INSTALAÇÃO

- [ ] WSL2 instalado
- [ ] Ubuntu instalado e configurado
- [ ] PostgreSQL instalado e rodando
- [ ] Node.js 18 instalado
- [ ] Frappe Bench instalado
- [ ] Bench criado
- [ ] Apps criados (6 apps)
- [ ] Site criado
- [ ] Apps instalados no site
- [ ] Sistema acessível em http://localhost:8000

---

**Status:** 🟢 Guia completo criado - Pronto para instalação!
