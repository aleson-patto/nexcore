@echo off
chcp 65001 >nul
echo ========================================
echo   NexCore - Enviar para GitHub
echo   Repositorio: aleson-patto/nexcore
echo ========================================
echo.

cd /d "D:\NOVO ERP"
if errorlevel 1 (
    echo Erro: nao foi possivel entrar na pasta do projeto.
    pause
    exit /b 1
)

set "GITCMD="
where git >nul 2>nul && set GITCMD=git
if "%GITCMD%"=="" if exist "C:\Program Files\Git\bin\git.exe" set "GITCMD=C:\Program Files\Git\bin\git.exe"
if "%GITCMD%"=="" if exist "C:\Program Files (x86)\Git\bin\git.exe" set "GITCMD=C:\Program Files (x86)\Git\bin\git.exe"
if "%GITCMD%"=="" (
    echo Git nao encontrado. Instale: https://git-scm.com/download/win
    echo Depois execute este script de novo.
    pause
    exit /b 1
)
if not "%GITCMD%"=="git" set "PATH=%PATH%;C:\Program Files\Git\bin"
echo Usando: %GITCMD%
echo.

echo [1/7] git init...
git init
if errorlevel 1 goto erro

echo [2/6] git add .
git add .
if errorlevel 1 goto erro

echo [3/6] Configurando nome/email (apenas neste repo)...
git config user.email "aleson-patto@users.noreply.github.com"
git config user.name "aleson-patto"

echo [4/7] git commit...
git commit -m "first commit"
if errorlevel 1 goto erro

echo [5/7] git branch -M main...
git branch -M main
if errorlevel 1 goto erro

echo [6/7] git remote add origin...
git remote remove origin 2>nul
git remote add origin https://github.com/aleson-patto/nexcore.git
if errorlevel 1 goto erro

echo [7/7] git push...
echo.
echo Se pedir usuario/senha: use seu usuario GitHub e um Personal Access Token como senha.
echo (GitHub ^> Settings ^> Developer settings ^> Personal access tokens)
echo.
git push -u origin main
if errorlevel 1 (
    echo.
    echo Push falhou. Verifique usuario/senha ou token em: GIT_GITHUB_NEXCORE.md
    pause
    exit /b 1
)

echo.
echo Concluido. Projeto enviado para https://github.com/aleson-patto/nexcore
pause
exit /b 0

:erro
echo.
echo Ocorreu um erro. Veja as mensagens acima.
pause
exit /b 1
