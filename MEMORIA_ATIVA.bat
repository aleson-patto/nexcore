@echo off
title NEXCORE - Memoria Ativa do Sistema
color 0A

echo.
echo ========================================
echo   NEXCORE - MEMORIA ATIVA DO SISTEMA
echo ========================================
echo.
echo [STATUS ATUAL DO PROJETO]
echo.

:: Verificar status do WSL2
echo [1] Verificando WSL2...
wsl --list --verbose >nul 2>&1
if %errorlevel% equ 0 (
    echo     [OK] WSL2 esta instalado
    wsl --list --verbose
) else (
    echo     [PENDENTE] WSL2 precisa ser instalado
    echo     Execute: wsl --install
)

echo.
echo [2] Verificando Bench...
if exist "nexcore-bench" (
    echo     [OK] Bench criado
) else (
    echo     [PENDENTE] Bench ainda nao foi criado
)

echo.
echo [3] Verificando Apps...
if exist "nexcore-bench\apps\nexcore" (
    echo     [OK] App nexcore criado
) else (
    echo     [PENDENTE] App nexcore nao criado
)

if exist "nexcore-bench\apps\nexisp" (
    echo     [OK] App nexisp criado
) else (
    echo     [PENDENTE] App nexisp nao criado
)

if exist "nexcore-bench\apps\nexmind" (
    echo     [OK] App nexmind criado
) else (
    echo     [PENDENTE] App nexmind nao criado
)

if exist "nexcore-bench\apps\nexstore" (
    echo     [OK] App nexstore criado
) else (
    echo     [PENDENTE] App nexstore nao criado
)

if exist "nexcore-bench\apps\nextalk" (
    echo     [OK] App nextalk criado
) else (
    echo     [PENDENTE] App nextalk nao criado
)

if exist "nexcore-bench\apps\nexflow" (
    echo     [OK] App nexflow criado
) else (
    echo     [PENDENTE] App nexflow nao criado
)

echo.
echo ========================================
echo   DOCUMENTACAO DISPONIVEL
echo ========================================
echo.
echo [1] INICIO_RAPIDO.md - Comece aqui
echo [2] GUIA_COMPLETO_INSTALACAO.md - Guia passo a passo
echo [3] MEMORIA_ATIVIDADES.md - Historico completo
echo [4] ESTRUTURA_COMPLETA.md - Estrutura de diretorios
echo [5] PLANO_IMPLEMENTACAO_NEXCORE.md - Plano de implementacao
echo.
echo ========================================
echo   CREDENCIAIS PADRAO
echo ========================================
echo.
echo Ubuntu/WSL2:
echo   Usuario: nexcore
echo   Senha: nexcore123
echo.
echo PostgreSQL:
echo   Usuario: postgres
echo   Senha: nexcore123
echo   Database: nexcore_db
echo.
echo NexCore:
echo   URL: http://localhost:8000
echo   Usuario: Administrator
echo   Senha: admin123
echo.
echo ========================================
echo   PROXIMOS PASSOS
echo ========================================
echo.
echo 1. Abrir WSL2/Ubuntu
echo 2. Seguir GUIA_COMPLETO_INSTALACAO.md
echo 3. Instalar PostgreSQL
echo 4. Instalar Frappe Framework
echo 5. Criar bench e apps
echo.
echo ========================================
echo.

:: Abrir documentacao de memoria
echo Abrindo MEMORIA_ATIVIDADES.md...
start notepad "MEMORIA_ATIVIDADES.md"

:: Opcao para abrir guia completo
echo.
set /p abrir="Deseja abrir o GUIA_COMPLETO_INSTALACAO.md? (S/N): "
if /i "%abrir%"=="S" (
    start notepad "GUIA_COMPLETO_INSTALACAO.md"
)

echo.
echo Pressione qualquer tecla para sair...
pause >nul
