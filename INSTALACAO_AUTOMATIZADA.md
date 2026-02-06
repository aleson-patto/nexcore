# 🚀 INSTALAÇÃO AUTOMATIZADA - NEXCORE

**Sistema de instalação completo para Windows + WSL2**

---

## 📋 ETAPAS DA INSTALAÇÃO

### **ETAPA 1: Instalar WSL2 e Ubuntu**
### **ETAPA 2: Instalar PostgreSQL**
### **ETAPA 3: Instalar Frappe Framework**
### **ETAPA 4: Criar Bench e Apps**
### **ETAPA 5: Configurar e Iniciar**

---

## 🎯 DETALHES COMPLETOS

### **ETAPA 1: WSL2 e Ubuntu**

**Objetivo:** Criar ambiente Linux no Windows

**Comandos:**
```powershell
# Verificar se WSL2 está instalado
wsl --status

# Se não estiver, instalar
wsl --install

# Instalar Ubuntu especificamente
wsl --install -d Ubuntu-22.04

# Verificar instalação
wsl --list --verbose
```

**Tempo estimado:** 10-15 minutos  
**Requisitos:** Reinicialização do Windows

---

### **ETAPA 2: PostgreSQL**

**Objetivo:** Instalar e configurar PostgreSQL no WSL2

**Comandos (dentro do WSL2/Ubuntu):**
```bash
# Atualizar sistema
sudo apt update && sudo apt upgrade -y

# Instalar PostgreSQL
sudo apt install -y postgresql postgresql-contrib

# Iniciar serviço
sudo service postgresql start

# Configurar PostgreSQL
sudo -u postgres psql -c "ALTER USER postgres PASSWORD 'nexcore123';"
sudo -u postgres createdb nexcore_db

# Verificar instalação
sudo -u postgres psql -c "\l"
```

**Tempo estimado:** 5-10 minutos  
**Senha padrão:** nexcore123 (será alterada depois)

---

### **ETAPA 3: Frappe Framework**

**Objetivo:** Instalar Frappe Bench e dependências

**Comandos (dentro do WSL2/Ubuntu):**
```bash
# Instalar dependências do sistema
sudo apt install -y python3-pip python3-dev python3-venv \
    python3-setuptools python3-wheel \
    mariadb-client \
    redis-server \
    git curl wget \
    libffi-dev libssl-dev \
    libmariadb-dev \
    libpq-dev \
    nodejs npm

# Instalar Node.js 18 via nvm (recomendado)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install 18
nvm use 18
nvm alias default 18

# Instalar yarn
npm install -g yarn

# Instalar Frappe Bench
pip3 install frappe-bench

# Verificar instalação
bench --version
```

**Tempo estimado:** 15-20 minutos

---

### **ETAPA 4: Criar Bench e Apps**

**Objetivo:** Criar ambiente de desenvolvimento

**Comandos (dentro do WSL2/Ubuntu):**
```bash
# Navegar para o diretório do projeto
cd /mnt/d/NOVO\ ERP

# Criar bench
bench init nexcore-bench --frappe-branch version-15 --python python3

# Entrar no bench
cd nexcore-bench

# Criar apps
bench new-app nexcore
bench new-app nexisp
bench new-app nexmind
bench new-app nexstore
bench new-app nextalk
bench new-app nexflow

# Verificar apps criados
ls apps/
```

**Tempo estimado:** 10-15 minutos

---

### **ETAPA 5: Configurar PostgreSQL e Criar Site**

**Objetivo:** Configurar banco e instalar apps

**Comandos (dentro do WSL2/Ubuntu, no bench):**
```bash
# Configurar PostgreSQL no bench
bench set-config -g db_host localhost
bench set-config -g db_port 5432
bench set-config -g db_name nexcore_db
bench set-config -g db_user postgres
bench set-config -g db_password nexcore123

# Criar site
bench new-site nexcore.localhost \
    --db-type postgres \
    --db-host localhost \
    --db-port 5432 \
    --db-name nexcore_db \
    --db-user postgres \
    --db-password nexcore123 \
    --admin-password admin123 \
    --no-mariadb-socket

# Instalar apps no site
bench --site nexcore.localhost install-app nexcore
bench --site nexcore.localhost install-app nexisp
bench --site nexcore.localhost install-app nexmind
bench --site nexcore.localhost install-app nexstore
bench --site nexcore.localhost install-app nextalk
bench --site nexcore.localhost install-app nexflow

# Migrar banco de dados
bench --site nexcore.localhost migrate
```

**Tempo estimado:** 15-20 minutos

---

### **ETAPA 6: Iniciar Sistema**

**Objetivo:** Iniciar servidor de desenvolvimento

**Comandos:**
```bash
# Iniciar servidor
bench start

# Ou em modo produção
bench serve --port 8000
```

**Acesso:** http://localhost:8000  
**Usuário:** Administrator  
**Senha:** admin123

---

## 📝 SCRIPT AUTOMATIZADO

Criando script para automatizar tudo...

---

**Status:** 🟡 Em desenvolvimento
