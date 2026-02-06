# Fazer o tema NexCore aparecer (passo a passo)

O hook já foi ajustado para `/assets/nexcore/css/nexcore_theme.css` e o CSS foi atualizado com uma regra de teste.

## No terminal do Ubuntu (WSL), na pasta do bench

1. **Parar o servidor** (se estiver rodando): `Ctrl+C`.

2. **Limpar cache do site:**
   ```bash
   cd ~/nexcore-bench
   bench --site nexcore.localhost clear-cache
   ```

3. **Recompilar o app nexcore:**
   ```bash
   bench build --app nexcore
   ```

4. **Subir de novo:**
   ```bash
   bench start
   ```

5. **No navegador:**
   - Abra **http://localhost:8000** (ou **http://nexcore.localhost:8000**).
   - Faça um **refresh forçado**: `Ctrl+Shift+R` (ou `Ctrl+F5`).
   - Ou abra uma **janela anônima** e acesse de novo.

## Como saber se o tema está carregando

- **Se aparecer uma faixa azul no topo da página** (acima do cabeçalho): o CSS está carregando e o tema está ativo.
- **Se continuar tudo branco/cinza sem a faixa:** o CSS ainda não está sendo carregado.

## Se ainda não aparecer

1. **Conferir no navegador (F12 → aba Rede):**
   - Recarregue a página.
   - Procure por `nexcore_theme.css`.
   - Se estiver **404**: o path do arquivo ainda está errado ou o arquivo não está em `apps/nexcore/nexcore/public/css/`.
   - Se estiver **200**: o arquivo carrega; nesse caso o layout pode estar usando outras classes (podemos ajustar o CSS).

2. **Conferir o hook no WSL:**
   ```bash
   grep app_include_css ~/nexcore-bench/apps/nexcore/nexcore/hooks.py
   ```
   Deve aparecer: `app_include_css = ["/assets/nexcore/css/nexcore_theme.css"]`

3. **Conferir se o arquivo existe:**
   ```bash
   ls -la ~/nexcore-bench/apps/nexcore/nexcore/public/css/nexcore_theme.css
   ```

Depois de seguir estes passos, diga o que você viu (faixa azul sim/não, e na aba Rede o que aparece para `nexcore_theme.css`).
