# 🚀 SCRIPT DE INSTALAÇÃO AUTOMATIZADA - NEXCORE
# Windows PowerShell Script

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  INSTALAÇÃO NEXCORE - AUTOMATIZADA" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar se está rodando como Administrador
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "⚠️  Este script precisa ser executado como Administrador!" -ForegroundColor Yellow
    Write-Host "   Clique com botão direito e selecione 'Executar como administrador'" -ForegroundColor Yellow
    pause
    exit 1
}

# ETAPA 1: Verificar/Instalar WSL2
Write-Host "📦 ETAPA 1: Verificando WSL2..." -ForegroundColor Green
$wslStatus = wsl --status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "   Instalando WSL2..." -ForegroundColor Yellow
    wsl --install
    Write-Host "   ✅ WSL2 instalado. REINICIE O COMPUTADOR e execute este script novamente." -ForegroundColor Green
    pause
    exit 0
} else {
    Write-Host "   ✅ WSL2 já está instalado" -ForegroundColor Green
}

# Verificar se Ubuntu está instalado
$ubuntuInstalled = wsl --list | Select-String "Ubuntu"
if (-not $ubuntuInstalled) {
    Write-Host "   Instalando Ubuntu..." -ForegroundColor Yellow
    wsl --install -d Ubuntu-22.04
    Write-Host "   ✅ Ubuntu instalado" -ForegroundColor Green
} else {
    Write-Host "   ✅ Ubuntu já está instalado" -ForegroundColor Green
}

Write-Host ""

# ETAPA 2: Executar instalação no WSL2
Write-Host "📦 ETAPA 2: Executando instalação no WSL2..." -ForegroundColor Green
Write-Host "   Isso pode levar alguns minutos..." -ForegroundColor Yellow

# Criar script de instalação no WSL2
$wslScript = @"
#!/bin/bash
set -e

echo "========================================"
echo "  INSTALAÇÃO NEXCORE NO WSL2"
echo "========================================"
echo ""

# Atualizar sistema
echo "📦 Atualizando sistema..."
sudo apt update && sudo apt upgrade -y

# Instalar PostgreSQL
echo "📦 Instalando PostgreSQL..."
sudo apt install -y postgresql postgresql-contrib

# Iniciar PostgreSQL
echo "📦 Iniciando PostgreSQL..."
sudo service postgresql start

# Configurar PostgreSQL
echo "📦 Configurando PostgreSQL..."
sudo -u postgres psql -c "ALTER USER postgres PASSWORD 'nexcore123';" || true
sudo -u postgres createdb nexcore_db 2>/dev/null || true

# Instalar dependências do Frappe
echo "📦 Instalando dependências do Frappe..."
sudo apt install -y python3-pip python3-dev python3-venv \
    python3-setuptools python3-wheel \
    redis-server \
    git curl wget \
    libffi-dev libssl-dev \
    libpq-dev \
    build-essential

# Instalar Node.js via nvm
echo "📦 Instalando Node.js..."
if [ ! -d "$HOME/.nvm" ]; then
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
fi
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm install 18
nvm use 18
nvm alias default 18

# Instalar yarn
echo "📦 Instalando Yarn..."
npm install -g yarn

# Instalar Frappe Bench
echo "📦 Instalando Frappe Bench..."
pip3 install --user frappe-bench

# Adicionar ao PATH
export PATH="$HOME/.local/bin:$PATH"
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc

echo ""
echo "✅ Instalação base concluída!"
echo ""
"@

# Salvar script temporário
$wslScriptPath = "$env:TEMP\install-nexcore-wsl.sh"
$wslScript | Out-File -FilePath $wslScriptPath -Encoding UTF8

# Executar no WSL2
Write-Host "   Executando instalação (isso pode levar 15-20 minutos)..." -ForegroundColor Yellow
wsl bash $wslScriptPath

Write-Host ""
Write-Host "✅ ETAPA 2 concluída!" -ForegroundColor Green
Write-Host ""

# ETAPA 3: Criar bench e apps
Write-Host "📦 ETAPA 3: Criando bench e apps..." -ForegroundColor Green

$benchScript = @"
#!/bin/bash
set -e

export PATH="$HOME/.local/bin:$PATH"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use 18

# Navegar para o diretório
cd /mnt/d/NOVO\ ERP

# Criar bench
echo "📦 Criando bench..."
bench init nexcore-bench --frappe-branch version-15 --python python3 || echo "Bench já existe"

# Entrar no bench
cd nexcore-bench

# Criar apps
echo "📦 Criando apps..."
bench new-app nexcore --no-git || echo "App nexcore já existe"
bench new-app nexisp --no-git || echo "App nexisp já existe"
bench new-app nexmind --no-git || echo "App nexmind já existe"
bench new-app nexstore --no-git || echo "App nexstore já existe"
bench new-app nextalk --no-git || echo "App nextalk já existe"
bench new-app nexflow --no-git || echo "App nexflow já existe"

echo ""
echo "✅ Bench e apps criados!"
echo ""
"@

$benchScriptPath = "$env:TEMP\create-bench.sh"
$benchScript | Out-File -FilePath $benchScriptPath -Encoding UTF8

Write-Host "   Executando criação do bench..." -ForegroundColor Yellow
wsl bash $benchScriptPath

Write-Host ""
Write-Host "✅ ETAPA 3 concluída!" -ForegroundColor Green
Write-Host ""

# ETAPA 4: Configurar site
Write-Host "📦 ETAPA 4: Configurando site..." -ForegroundColor Green
Write-Host "   Isso pode levar alguns minutos..." -ForegroundColor Yellow

$siteScript = @"
#!/bin/bash
set -e

export PATH="$HOME/.local/bin:$PATH"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use 18

cd /mnt/d/NOVO\ ERP/nexcore-bench

# Configurar PostgreSQL
bench set-config -g db_host localhost
bench set-config -g db_port 5432
bench set-config -g db_name nexcore_db
bench set-config -g db_user postgres
bench set-config -g db_password nexcore123

# Criar site (se não existir)
if [ ! -d "sites/nexcore.localhost" ]; then
    echo "📦 Criando site..."
    bench new-site nexcore.localhost \
        --db-type postgres \
        --db-host localhost \
        --db-port 5432 \
        --db-name nexcore_db \
        --db-user postgres \
        --db-password nexcore123 \
        --admin-password admin123 \
        --no-mariadb-socket || echo "Site já existe"
fi

# Instalar apps
echo "📦 Instalando apps..."
bench --site nexcore.localhost install-app nexcore || echo "App já instalado"
bench --site nexcore.localhost install-app nexisp || echo "App já instalado"
bench --site nexcore.localhost install-app nexmind || echo "App já instalado"
bench --site nexcore.localhost install-app nexstore || echo "App já instalado"
bench --site nexcore.localhost install-app nextalk || echo "App já instalado"
bench --site nexcore.localhost install-app nexflow || echo "App já instalado"

# Migrar
bench --site nexcore.localhost migrate

echo ""
echo "✅ Site configurado!"
echo ""
"@

$siteScriptPath = "$env:TEMP\configure-site.sh"
$siteScript | Out-File -FilePath $siteScriptPath -Encoding UTF8

Write-Host "   Configurando site..." -ForegroundColor Yellow
wsl bash $siteScriptPath

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  ✅ INSTALAÇÃO CONCLUÍDA!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Para iniciar o sistema, execute:" -ForegroundColor Yellow
Write-Host "  wsl" -ForegroundColor White
Write-Host "  cd /mnt/d/NOVO\ ERP/nexcore-bench" -ForegroundColor White
Write-Host "  bench start" -ForegroundColor White
Write-Host ""
Write-Host "Acesse: http://localhost:8000" -ForegroundColor Cyan
Write-Host "Usuário: Administrator" -ForegroundColor Cyan
Write-Host "Senha: admin123" -ForegroundColor Cyan
Write-Host ""
pause
