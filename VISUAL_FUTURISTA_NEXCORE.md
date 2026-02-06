# Visual mais organizado e futurista – NexCore

Este guia explica como deixar o sistema **mais visual, organizado e futurista**, com tema escuro, cores NexCore e layout mais moderno.

---

## O que vamos alterar

| Antes | Depois (objetivo) |
|-------|-------------------|
| Fundo branco, cinza claro | Tema escuro ou tons escuros na barra lateral |
| Logo "F" | Logo NexCore (já no outro guia) |
| Visual padrão | Cantos arredondados, sombras leves, espaçamento melhor |
| Pouca cor | Cor de destaque NexCore (ex.: azul/ciano) em botões e links |
| Listas simples | Cards e seções mais organizadas |

Tudo isso é feito com **CSS customizado** no app **nexcore** do seu bench (no WSL).

---

## Onde fica o bench

O bench está no **Ubuntu (WSL)** em:

```text
~/nexcore-bench/apps/nexcore/
```

Ou seja: pasta do usuário **nexcore** → **nexcore-bench** → **apps** → **nexcore**.

---

## Opção fácil: script automático

Foi criado um script que faz tudo por você (copia o CSS e atualiza o hooks.py).

No **terminal do Ubuntu (WSL)**, rode **uma linha**:

```bash
cd ~/nexcore-bench/apps/nexcore && bash "/mnt/d/NOVO ERP/tema_nexcore/aplicar_tema.sh"
```

Depois:

```bash
cd ~/nexcore-bench
bench build --app nexcore
bench start
```

Atualize o navegador (F5 ou Ctrl+F5). Pronto.

*(Se o disco do projeto for outro, troque `/mnt/d/` pelo caminho certo. Ex.: se for `E:\NOVO ERP`, use `/mnt/e/NOVO ERP`.)*

---

## Passo a passo manual (se preferir)

### Passo 1 – Criar a pasta e o arquivo CSS no bench

No **terminal do Ubuntu** (WSL), rode:

```bash
cd ~/nexcore-bench/apps/nexcore
mkdir -p nexcore/public/css
```

Depois crie o arquivo de tema:

1. No **Windows**, abra o arquivo **D:\NOVO ERP\tema_nexcore\nexcore_theme.css** e copie **todo** o conteúdo (Ctrl+A, Ctrl+C).
2. No **WSL**, crie o arquivo e cole o conteúdo:

```bash
nano nexcore/public/css/nexcore_theme.css
```

Cole o conteúdo (Ctrl+Shift+V no terminal), salve (Ctrl+O, Enter, Ctrl+X no nano).

**Alternativa:** Se usar VS Code com a extensão "Remote - WSL", abra a pasta `~/nexcore-bench/apps/nexcore`, crie a pasta `nexcore/public/css` e o arquivo `nexcore_theme.css` lá, e copie o conteúdo do arquivo em **D:\NOVO ERP\tema_nexcore\nexcore_theme.css**.

---

## Passo 2 – Registrar o CSS no app (hooks.py)

**Importante:** A linha `app_include_css = ...` **não** é comando de terminal. Ela deve ficar **dentro do arquivo** `hooks.py`.

### 2.1 Abrir o arquivo hooks.py

No terminal (você já está em `~/nexcore-bench/apps/nexcore`):

```bash
nano hooks.py
```

Se aparecer “File not found”, o arquivo ainda não existe – o nano vai criar ao salvar.

### 2.2 Colocar a linha dentro do arquivo

**Dentro do editor nano**, digite ou cole **exatamente** esta linha (é código Python):

```python
app_include_css = ["nexcore/public/css/nexcore_theme.css"]
```

- Se o arquivo **hooks.py** estiver vazio, deixe só essa linha.
- Se já existir conteúdo (outras linhas como `app_name = "nexcore"`), **adicione** essa linha em uma nova linha (por exemplo no final).

### 2.3 Salvar e sair do nano

- **Ctrl+O** → Enter (salvar)
- **Ctrl+X** (sair)

**Não** digite `app_include_css = ...` no terminal; isso dá “command not found”. Só dentro do arquivo `hooks.py`.

---

## Passo 3 – Compilar e reiniciar

No terminal (dentro do bench):

```bash
cd ~/nexcore-bench
bench build --app nexcore
```

Depois **pare** o servidor (Ctrl+C no terminal onde está o `bench start`) e suba de novo:

```bash
bench start
```

Atualize a página no navegador (F5 ou Ctrl+F5 para limpar cache). O tema customizado deve aparecer.

---

## Passo 4 – Ajustar cores e estilo (opcional)

O arquivo **nexcore_theme.css** usa variáveis no início para você mudar rápido:

- **Cor de destaque** (botões, links, bordas): altere `--nexcore-primary`.
- **Barra lateral**: `--nexcore-sidebar-bg`.
- **Fundo da área principal**: `--nexcore-body-bg`.

Abra **nexcore/public/css/nexcore_theme.css** no WSL, mude os valores, salve, rode de novo:

```bash
cd ~/nexcore-bench
bench build --app nexcore
bench start
```

e atualize o navegador.

---

## Organização (Workspaces e atalhos)

Para deixar **mais organizado** (sem mexer em código):

1. **Atalhos:** No Frappe, use **Workspace** e coloque só os relatórios e documentos que você mais usa.
2. **Menus:** Em **Customize** (se disponível) ou na configuração de **Workspace**, agrupe por módulo (Usuários, Vendas, etc.).
3. **Dashboard:** Crie uma **Dashboard** com os links e gráficos mais importantes e defina como página inicial (se a versão permitir).

Isso deixa a navegação mais limpa e “futurista” no uso.

---

## Resumo

1. Criar **nexcore/public/css/nexcore_theme.css** no app nexcore (WSL) com o conteúdo do arquivo em **D:\NOVO ERP\tema_nexcore\nexcore_theme.css**.
2. Em **hooks.py** do app nexcore, definir **app_include_css = ["nexcore/public/css/nexcore_theme.css"]**.
3. Rodar **bench build --app nexcore** e depois **bench start**.
4. Atualizar o navegador (F5 / Ctrl+F5).
5. Ajustar cores e organização conforme a seção acima.

Assim o sistema fica com visual mais **organizado e futurista**, mantendo a identidade NexCore.

---

## Logo NexCore no lugar do "F"

Para trocar a logo **"F"** pela logo **NexCore** no topo:

1. Awesome Bar → **Website Settings** ou **System Settings**.
2. Em **Logo**, faça upload da logo NexCore (PNG, ex.: 200x60 px).
3. Salve e atualize a página.

Detalhes: **COMO_DEIXAR_SISTEMA_NEXCORE.md** (Passo 4 – Logo e favicon).
