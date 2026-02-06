@echo off
title NEXCORE - Acesso Rapido a Memoria
color 0B

echo.
echo ========================================
echo   NEXCORE - ACESSO RAPIDO
echo ========================================
echo.
echo Abrindo documentacao de memoria...
echo.

:: Abrir memoria de atividades
start notepad "MEMORIA_ATIVIDADES.md"

:: Aguardar um pouco
timeout /t 1 /nobreak >nul

:: Abrir guia completo
start notepad "GUIA_COMPLETO_INSTALACAO.md"

:: Aguardar um pouco
timeout /t 1 /nobreak >nul

:: Abrir inicio rapido
start notepad "INICIO_RAPIDO.md"

echo.
echo Documentacao aberta!
echo.
echo Pressione qualquer tecla para sair...
pause >nul
