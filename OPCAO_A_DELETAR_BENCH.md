# Opção A – Deletar o bench no WSL e começar do zero

**O que será removido:** todo o bench em `~/nexcore-bench` (Frappe, site, apps nexcore/nexisp/etc., banco, Redis, arquivos gerados).  
**O que permanece:** a pasta do projeto no Windows (`D:\NOVO ERP`) com documentação, tema, guias.

---

## Passo 1 – Parar tudo no WSL

No **terminal do Ubuntu (WSL)**:

1. Se o bench estiver rodando (`bench start`), pare com **Ctrl+C**.
2. (Opcional) Encerrar processos que possam estar usando o bench:
   ```bash
   pkill -f "bench" 2>/dev/null
   pkill -f "redis" 2>/dev/null
   ```
   Se der erro ou “process not found”, pode ignorar.

---

## Passo 2 – Deletar a pasta do bench

Ainda no WSL:

```bash
rm -rf ~/nexcore-bench
```

Isso remove:
- Apps (frappe, nexcore, nexisp, nexmind, nexstore, nextalk, nexflow)
- Site `nexcore.localhost` e banco (PostgreSQL)
- Redis (config e dados do bench)
- Virtualenv, node_modules, builds, etc.

**Confirme:** depois rode `ls ~/nexcore-bench` — deve dar “No such file or directory”.

---

## Passo 3 – O que NÃO foi apagado

- **Windows:** `D:\NOVO ERP` continua com todos os arquivos (COMO_DEIXAR_SISTEMA_NEXCORE.md, tema_nexcore, GUIA_USO_SISTEMA.md, etc.).
- **WSL:** só o diretório `~/nexcore-bench` foi removido. O resto do Ubuntu (usuário, PostgreSQL instalado no sistema, Node, etc.) continua.

---

## Quando quiser “subir de novo do zero”

Você precisará recriar o bench e o site. Resumo:

1. **Criar o bench de novo**
   ```bash
   cd ~
   bench init nexcore-bench --frappe-branch version-15
   cd nexcore-bench
   ```

2. **Criar o site** (ex.: com PostgreSQL)
   ```bash
   bench new-site nexcore.localhost --db-type postgres --admin-password admin123
   ```

3. **Recriar/instalar os apps** (nexcore e os outros) e configurar o tema de novo conforme o `COMO_DEIXAR_SISTEMA_NEXCORE.md` e a pasta `tema_nexcore`.

Se quiser, depois que você apagar o bench (Opção A), podemos montar um guia único “Recriar bench e site NexCore do zero” com todos os comandos na ordem certa.
