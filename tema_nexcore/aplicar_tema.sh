#!/bin/bash
# Aplicar tema NexCore no app nexcore do bench
# Execute no WSL, de dentro da pasta do app: cd ~/nexcore-bench/apps/nexcore && bash /mnt/d/NOVO\ ERP/tema_nexcore/aplicar_tema.sh

set -e

# Caminho do projeto no Windows (visto pelo WSL)
PROJETO="/mnt/d/NOVO ERP/tema_nexcore"
APP_DIR="$(pwd)"

if [ ! -f "$PROJETO/nexcore_theme.css" ]; then
  echo "Erro: Arquivo nexcore_theme.css não encontrado em $PROJETO"
  exit 1
fi

echo "=== Aplicando tema NexCore ==="
echo "App dir: $APP_DIR"

# 1. Criar pasta do CSS
mkdir -p nexcore/public/css
echo "OK: Pasta nexcore/public/css criada/verificada."

# 2. Copiar CSS
cp "$PROJETO/nexcore_theme.css" nexcore/public/css/nexcore_theme.css
echo "OK: nexcore_theme.css copiado."

# 3. Atualizar hooks.py
if [ ! -f hooks.py ]; then
  echo 'app_include_css = ["nexcore/public/css/nexcore_theme.css"]' > hooks.py
  echo "OK: hooks.py criado com app_include_css."
else
  if grep -q "nexcore_theme.css" hooks.py 2>/dev/null; then
    echo "OK: hooks.py já contém app_include_css (nexcore_theme.css)."
  else
    # Adicionar a linha no final (evitar conflito se já existir app_include_css)
    echo '' >> hooks.py
    echo 'app_include_css = ["nexcore/public/css/nexcore_theme.css"]' >> hooks.py
    echo "OK: Linha app_include_css adicionada ao hooks.py."
  fi
fi

echo ""
echo "=== Próximos passos ==="
echo "1. Rode: cd ~/nexcore-bench && bench build --app nexcore"
echo "2. Reinicie o servidor: bench start"
echo "3. Atualize o navegador (F5 ou Ctrl+F5)"
echo ""
echo "Tema aplicado com sucesso."
