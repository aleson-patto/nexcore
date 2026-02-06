# Como deixar o seu sistema com a sua identidade NexCore

Este guia explica **como funciona** e **o que fazer** para o sistema aparecer como **NexCore** (nome, logo, idioma e aparência).

---

## O que é “identidade NexCore”?

É tudo o que o usuário vê e reconhece como **sua marca**:

| O quê | Onde aparece | Exemplo |
|-------|----------------|--------|
| **Nome da empresa** | Relatórios, documentos, cabeçalhos | NexCore |
| **Nome do sistema** | Tela de login, título do site, rodapé | NexCore |
| **Idioma** | Menus, botões, mensagens | Português (Brasil) |
| **Logo** | Cabeçalho do site, relatórios, e-mails | Sua logo NexCore |
| **Favicon** | Aba do navegador | Ícone pequeno da NexCore |

Você não precisa programar nada: tudo isso é configurado **dentro do próprio sistema**, pelas telas de configuração.

---

## Como funciona (em resumo)

1. O sistema (Frappe) já tem telas prontas para:
   - **Configurações do sistema** (nome do sistema, idioma)
   - **Empresa** (nome da empresa, moeda, logo)
   - **Site** (logo, favicon, aparência)

2. Você entra no site como **Administrator**, abre essas telas e **altera os campos** (nome, idioma, faz upload da logo, etc.).

3. Depois de **salvar**, o sistema passa a mostrar **NexCore** e **português (Brasil)** onde você configurou.

Ou seja: **identidade NexCore = preencher e salvar** nessas configurações.

---

## Passo a passo: deixar o sistema com a ID NexCore

**Antes:** o servidor precisa estar rodando (`bench start`) e você acessa **http://localhost:8000**.

**Login:** usuário **Administrator**, senha **admin123**.

---

### Passo 1 – Idioma em Português (Brasil)

1. No **campo de busca no topo** (Awesome Bar), digite: **System Settings** e pressione Enter.
2. Abra **System Settings** (Configurações do Sistema).
3. Procure o campo **Language** (Idioma).
4. Selecione **Português (Brasil)** ou **Portuguese (Brazil)**.
5. Clique em **Save** (Salvar).
6. Atualize a página (F5).

**Resultado:** menus e textos passam a aparecer em português (Brasil) onde houver tradução.

---

### Passo 2 – Nome da empresa (Company)

1. No **campo de busca no topo**, digite: **Company** e abra a lista de **Company**.
2. Clique na **empresa** que aparece (geralmente a primeira).
3. Altere:
   - **Company Name** → `NexCore`
   - **Abbreviation** → `NEX` (ou o que preferir)
   - **Default Currency** → `BRL` (se for o caso)
4. Clique em **Save**.

**Resultado:** em documentos e relatórios, a empresa aparece como NexCore.

---

### Passo 3 – Nome do sistema e branding

1. No **campo de busca no topo**, digite: **System Settings** e abra.
2. Procure a parte de **Branding** ou **System**:
   - **App Name** ou **System Name** → coloque `NexCore`.
   - Se existir **Disable Standard Branding**, marque se quiser esconder “Powered by Frappe” (respeitando a licença).
3. Clique em **Save**.

**Resultado:** o sistema passa a se chamar NexCore na tela de login, título e rodapé.

---

### Passo 4 – Logo e favicon

A tela exata pode mudar conforme a versão. Tente nesta ordem:

**Opção A – Website Settings**

1. No **campo de busca no topo**, digite: **Website Settings** e abra.
2. Procure **Logo** e **Favicon**.
3. Faça **upload** da sua logo NexCore (ex.: PNG, ~200x60 px) e do favicon (ex.: .ico ou PNG 32x32).
4. Salve.

**Opção B – System Settings**

1. **System Settings** → procure **Logo** ou **Branding**.
2. Faça upload da logo e do favicon.
3. Salve.

**Opção C – Company**

1. Abra **Company** (como no Passo 2).
2. Se existir campo **Logo**, faça upload da logo NexCore.
3. Salve.

**Resultado:** sua logo aparece no cabeçalho do site e o favicon na aba do navegador.

---

## Ordem sugerida

1. **Idioma** (Passo 1) – para já ver as telas em pt-BR.
2. **Nome da empresa** (Passo 2) – NexCore nos documentos.
3. **Nome do sistema** (Passo 3) – NexCore na interface.
4. **Logo e favicon** (Passo 4) – identidade visual completa.

---

## Resumo

| O que você quer | Onde fazer | O que colocar |
|----------------|------------|----------------|
| Sistema em português | System Settings → Language | Português (Brasil) |
| Nome da empresa NexCore | Company → Company Name | NexCore |
| Nome do sistema NexCore | System Settings → App/System Name | NexCore |
| Logo e favicon | Website Settings ou System Settings ou Company | Upload dos arquivos |

Depois de salvar em cada tela, o sistema fica com **sua identidade NexCore**: nome, idioma e logo onde você configurou.

---

## Credenciais

- **URL:** http://localhost:8000  
- **Usuário:** Administrator  
- **Senha:** admin123  

Se o servidor não estiver ligado: no Ubuntu (WSL), `cd ~/nexcore-bench` e depois `bench start`.

---

Para mais detalhes técnicos, veja **IDENTIDADE_NEXCORE.md**.
