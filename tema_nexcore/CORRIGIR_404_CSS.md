# Corrigir 404 do tema (nexcore_theme.css)

O log mostrou: `GET /nexcore/public/css/nexcore_theme.css HTTP/1.1" 404`

O Frappe serve arquivos do app em **/assets/nexcore/** e não em /nexcore/public/. Por isso o path no `hooks.py` deve usar `assets/nexcore/css/nexcore_theme.css`.

---

## O que fazer no WSL

1. **Abra o hooks.py do app nexcore:**
   ```bash
   nano ~/nexcore-bench/apps/nexcore/nexcore/hooks.py
   ```

2. **Procure a linha** que contém `app_include_css` e **nexcore_theme.css**.

3. **Troque** de:
   ```python
   app_include_css = ["nexcore/public/css/nexcore_theme.css"]
   ```
   para:
   ```python
   app_include_css = ["assets/nexcore/css/nexcore_theme.css"]
   ```

4. **Salve:** Ctrl+O, Enter, Ctrl+X.

5. **Recompile e suba de novo** (se o bench estiver rodando, pare com Ctrl+C antes):
   ```bash
   cd ~/nexcore-bench
   bench build --app nexcore
   bench start
   ```

6. **Atualize o navegador** (F5 ou Ctrl+F5). O CSS deve carregar e o tema aparecer.

---

O arquivo **nexcore_theme.css** já está em `nexcore/public/css/`; só o path no hook que estava errado. Com o path `assets/nexcore/css/nexcore_theme.css` o Frappe passa a servir em `/assets/nexcore/css/nexcore_theme.css` e o 404 some.
