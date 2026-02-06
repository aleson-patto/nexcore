@echo off
title NEXCORE - Instalar Ubuntu no WSL2
color 0B

echo.
echo ========================================
echo   NEXCORE - INSTALAR UBUNTU NO WSL2
echo ========================================
echo.
echo IMPORTANTE: Este script precisa ser executado
echo como Administrador!
echo.
echo Pressione qualquer tecla para continuar...
pause >nul

echo.
echo [1] Verificando se WSL2 esta instalado...
wsl --status >nul 2>&1
if %errorlevel% neq 0 (
    echo     [ERRO] WSL2 nao esta instalado!
    echo     Execute primeiro: wsl --install
    pause
    exit /b 1
)

echo     [OK] WSL2 esta instalado
echo.

echo [2] Verificando se Ubuntu ja esta instalado...
wsl -l -v 2>nul | findstr /i "Ubuntu" >nul
if %errorlevel% equ 0 (
    echo     [INFO] Ubuntu ja esta instalado!
    echo     Execute: wsl para abrir o Ubuntu
    pause
    exit /b 0
)

echo     [INFO] Ubuntu nao esta instalado. Instalando...
echo.

echo [3] Instalando Ubuntu 22.04 LTS...
echo     Isso pode levar alguns minutos...
echo.
wsl --install -d Ubuntu-22.04

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo   INSTALACAO CONCLUIDA!
    echo ========================================
    echo.
    echo Ubuntu foi instalado com sucesso!
    echo.
    echo PROXIMOS PASSOS:
    echo 1. Abra o Ubuntu (procure "Ubuntu" no menu Iniciar)
    echo 2. Configure usuario e senha na primeira vez
    echo 3. Execute: sudo apt update && sudo apt upgrade -y
    echo 4. Siga o GUIA_COMPLETO_INSTALACAO.md
    echo.
) else (
    echo.
    echo ========================================
    echo   ERRO NA INSTALACAO
    echo ========================================
    echo.
    echo A instalacao falhou. Possiveis causas:
    echo - Script nao foi executado como Administrador
    echo - Problemas de conexao com a internet
    echo - WSL2 nao esta totalmente configurado
    echo.
    echo Tente executar manualmente:
    echo   wsl --install -d Ubuntu-22.04
    echo.
)

echo.
echo Pressione qualquer tecla para sair...
pause >nul
