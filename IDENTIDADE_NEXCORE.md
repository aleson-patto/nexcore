# 🎨 IDENTIDADE NEXCORE – Aplicar ao sistema

**Objetivo:** Deixar o sistema com a cara da NexCore (nome, logo, cores, aparência).

---

## 📋 O que você tem hoje

- **Bench:** Frappe 15 + site `nexcore.localhost` (PostgreSQL)
- **Apps:** nexcore, nexisp, nexmind, nexstore, nextalk, nexflow (estrutura criada)
- **Acesso:** http://localhost:8000 — usuário `Administrator`, senha `admin123`

Para ter uma **“cópia do sistema” com identidade NexCore**, há duas frentes:

1. **Identidade visual** – nome da empresa, logo, favicon, tema (já dá para fazer no que você tem).
2. **Funcionalidade de ERP** – se quiser o mesmo tipo de sistema do ERPNext (Vendas, Compras, Estoque, etc.), isso exige **MariaDB**; com PostgreSQL hoje dá para seguir só com identidade + seus apps.

Este guia foca na **identidade NexCore** no sistema que já está rodando.

---

## 0. Idioma: Português (Brasil) – pt-BR

Para deixar **todo o sistema em português (Brasil)**:

### Pelo site (recomendado)

1. Com o **bench start** rodando, acesse http://localhost:8000 e faça login (**Administrator** / **admin123**).
2. No **Awesome Bar** (campo de busca no topo), digite: **Configurações do Sistema** ou **System Settings** e abra.
3. Procure o campo **Idioma** / **Language**.
4. Selecione **Português (Brasil)** ou **Portuguese (Brazil)** (código **pt-BR**).
5. Salve.
6. Atualize a página (F5) ou faça logout e login de novo para aplicar em todo o sistema.

### Por usuário (opcional)

Cada usuário pode definir o idioma em:

1. Clique no ícone do usuário (canto superior direito) → **Minhas Configurações** / **My Settings**.
2. Campo **Idioma** / **Language** → **Português (Brasil)**.
3. Salve e atualize a página.

### Observação

- O Frappe já inclui traduções para **pt-BR** em muitos módulos; menus, labels e mensagens passam a aparecer em português onde houver tradução.
- Em alguns pontos pode ainda aparecer texto em inglês (campos ou apps sem tradução completa).
- Em versões antigas, **pt-BR** às vezes usa traduções de **pt** (Portugal); mesmo assim, o sistema fica em português.

Depois disso, o sistema fica em **pt-BR** na interface.

---

## 1. Ajustar identidade no sistema (pelo site)

Com o **bench start** rodando e o site aberto em http://localhost:8000:

### 1.1 Nome da empresa (Company)

1. Faça login como **Administrator** / **admin123**.
2. No **Awesome Bar** (campo de busca no topo), digite: **Company** e abra o DocType **Company**.
3. Abra o registro da empresa padrão (ex.: primeira company da lista).
4. Altere:
   - **Company Name:** `NexCore`
   - **Abbreviation:** `NEX` (ou o que preferir)
   - **Default Currency:** BRL (se for o caso)
5. Salve.

### 1.2 Sistema e branding (System Settings)

1. Awesome Bar → **System Settings**.
2. Em **Branding** (ou campos de aparência):
   - **App Name** / **System Name:** `NexCore`
   - **Disable Standard Branding:** marque se quiser esconder “Powered by Frappe” no rodapé (conforme sua licença).
3. Salve.

### 1.3 Logo e favicon

1. Awesome Bar → **Website Settings** (ou **System Settings**, conforme a versão).
2. Em **Branding** ou **Logo**:
   - **Logo:** faça upload da logo NexCore (recomendado: PNG com fundo transparente, ~200x60 px).
   - **Favicon:** faça upload do ícone do site (ex.: .ico ou PNG 32x32).
3. Salve.

Se não tiver **Website Settings**, em algumas versões o logo fica em **System Settings** ou em **Company** (campo **Logo**).

### 1.4 Cores / tema (se disponível)

1. Awesome Bar → **Website Theme** ou **Color** (se existir).
2. Defina cores primárias/secundárias da NexCore (ex.: hex da sua marca).
3. Salve.

Em Frappe 15 o tema padrão pode não ter muitas opções de cor; mesmo assim, **Company Name**, **System Name**, **Logo** e **Favicon** já deixam o sistema com identidade NexCore.

---

## 2. Resumo rápido

| Onde              | O que alterar                          |
|-------------------|----------------------------------------|
| **System Settings** | **Idioma** = Português (Brasil) / pt-BR |
| **Company**       | Nome da empresa = NexCore, Abreviação   |
| **System Settings** | Nome do sistema = NexCore, branding  |
| **Logo / Favicon**| Upload da logo e do favicon NexCore    |

Depois disso, ao acessar http://localhost:8000, o sistema fica em **português (Brasil)** e com identidade **NexCore** (nome, logo, favicon).

---

## 3. Se no futuro quiser o ERP completo (estilo ERPNext)

O **ERPNext** (Vendas, Compras, Estoque, Contabilidade, etc.) hoje depende de **MariaDB**, não de PostgreSQL.

Para ter uma “cópia” do sistema ERPNext com identidade NexCore seria necessário:

1. Instalar **MariaDB** no WSL.
2. Criar um **novo site** usando MariaDB (ou migrar o atual).
3. Rodar: `bench get-app erpnext` (branch version-15).
4. Instalar no site: `bench --site <seu_site> install-app erpnext`.
5. Aplicar de novo os passos de identidade acima (Company, Logo, System Name, etc.) nesse site.

Enquanto estiver só em PostgreSQL, o caminho é: **identidade NexCore no Frappe + seus apps** (nexcore, nexisp, etc.), como descrito acima.

---

## 4. Credenciais (lembrete)

- **URL:** http://localhost:8000  
- **Usuário:** Administrator  
- **Senha:** admin123  
- **Bench:** `~/nexcore-bench` (WSL)  
- **Parar servidor:** Ctrl+C no terminal onde rodou `bench start`  
- **Subir de novo:** `cd ~/nexcore-bench && bench start`

---

**Status:** Com os passos da seção 1, o sistema fica com identidade NexCore (nome, logo, favicon e branding disponíveis).
