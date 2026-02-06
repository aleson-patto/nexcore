# Enviar o projeto NexCore para o GitHub

Repositório: **https://github.com/aleson-patto/nexcore**

---

## Comandos (projeto já existe – não sobrescrever o README)

Abra o **PowerShell** ou **Prompt de comando** e vá até a pasta do projeto. Depois rode **na ordem**:

```bash
cd "D:\NOVO ERP"

git init
git add .
git commit -m "first commit"
git branch -M main
git remote add origin git@github.com:aleson-patto/nexcore.git
git push -u origin main
```

**Importante:** Não use `echo "# nexcore" >> README.md` — o seu **README.md** já existe e está completo. O comando acima envia **todo o projeto** (documentação, tema, apps, scripts), respeitando o `.gitignore`.

---

## Se der erro no `git push`

### "Permission denied (publickey)" ou erro de SSH

- O GitHub está esperando **chave SSH**. Ou você configura uma chave no seu PC e adiciona em GitHub → Settings → SSH Keys, ou usa **HTTPS** em vez de SSH:

```bash
git remote remove origin
git remote add origin https://github.com/aleson-patto/nexcore.git
git push -u origin main
```

Aí o GitHub vai pedir **usuário e senha** (ou token de acesso pessoal). Se a conta tiver 2FA, use um **Personal Access Token** em vez da senha.

### "Support for password authentication was removed"

- Use **Personal Access Token**: GitHub → Settings → Developer settings → Personal access tokens → Generate new token. Use o token como **senha** quando o `git push` pedir.

### Repositório já tem conteúdo (ex.: README criado no GitHub)

Se você criou o repositório no GitHub com um README e agora o `git push` reclama de “histórico não relacionado”:

```bash
git pull origin main --allow-unrelated-histories
# Resolva conflitos se aparecerem (ex.: README), depois:
git push -u origin main
```

---

## Resumo

| Passo | Comando |
|-------|---------|
| 1 | `cd "D:\NOVO ERP"` |
| 2 | `git init` |
| 3 | `git add .` |
| 4 | `git commit -m "first commit"` |
| 5 | `git branch -M main` |
| 6 | `git remote add origin git@github.com:aleson-patto/nexcore.git` |
| 7 | `git push -u origin main` |

O arquivo **.gitignore** na raiz evita enviar pastas como `env/`, `node_modules/`, `__pycache__/`, etc.
