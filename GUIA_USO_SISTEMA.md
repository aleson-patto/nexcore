# Guia de uso do sistema NexCore

Guia para usuários que acessam o sistema no dia a dia (acesso, navegação e tarefas comuns).

---

## 1. Acesso ao sistema

### 1.1 URL e credenciais

| Item | Valor |
|------|--------|
| **URL** | http://localhost:8000 (desenvolvimento) ou a URL do seu servidor (produção) |
| **Usuário** | O que foi criado para você (ex.: Administrator, ou seu usuário) |
| **Senha** | Definida pelo administrador ou na primeira alteração de senha |

### 1.2 Primeiro acesso

1. Abra o navegador e digite a URL do sistema.
2. Na tela de login, informe **usuário** e **senha**.
3. Clique em **Entrar** (ou **Login**).
4. Se for a primeira vez, troque a senha em **Minha Conta** (veja abaixo).

---

## 2. Navegação

### 2.1 Barra superior

- **Menu (ícone ☰):** abre e fecha o menu lateral.
- **Campo de busca (Awesome Bar):** digite o nome de qualquer tela, relatório ou documento (ex.: “Usuário”, “Cliente”, “Relatório de vendas”) e pressione Enter para abrir.
- **Ícone de notificações:** alertas e mensagens.
- **Ajuda:** links de ajuda (se configurado).
- **Seu nome/avatar:** clique para acessar **Minha Conta** e **Sair**.

### 2.2 Menu lateral

- Lista de **módulos** e **workspaces** (ex.: Início, Usuários, Configurações).
- Clique em um item para abrir a tela.
- O item em destaque (cor diferente) é a tela atual.

### 2.3 Área principal

- Exibe a tela selecionada: lista de documentos, formulário, relatório ou dashboard.
- Use **+ Novo** para criar um registro e **Editar** para alterar um existente.

---

## 3. Tarefas comuns

### 3.1 Alterar minha senha

1. Clique no seu **avatar/nome** (canto superior direito).
2. Escolha **Minha Conta** (ou **My Account**).
3. Na opção **Redefinir Senha**, clique no link **Redefinir Senha**.
4. Informe a senha atual e a nova senha duas vezes.
5. Salve.

### 3.2 Editar meu perfil (nome, e-mail, foto)

1. **Minha Conta** → ao lado do seu nome, clique em **Editar Perfil** (ou no ícone de lápis).
2. Altere nome, e-mail, foto, etc.
3. Salve.

### 3.3 Alterar idioma para Português (Brasil)

1. **Minha Conta** (ou ícone do usuário → Minhas Configurações).
2. No campo **Idioma** (Language), selecione **Português (Brasil)**.
3. Salve e atualize a página (F5) se necessário.

### 3.4 Abrir um documento ou relatório pelo nome

1. Use o **campo de busca** no topo (Awesome Bar).
2. Digite parte do nome (ex.: “Cliente”, “Fatura”, “Usuário”).
3. Selecione o item na lista ou pressione Enter para abrir.

### 3.5 Criar um novo registro (ex.: novo usuário, novo cliente)

1. Abra o módulo ou a lista correta (pelo menu ou pela busca).
2. Clique em **+ Novo** (canto inferior direito ou no topo da lista).
3. Preencha os campos obrigatórios e salve.

### 3.6 Sair do sistema

1. Clique no seu **avatar/nome** (canto superior direito).
2. Escolha **Sair** (ou **Logout**).

---

## 4. Atalhos de teclado (se disponíveis)

| Atalho | Ação |
|--------|------|
| **Ctrl + G** | Focar no campo de busca (Awesome Bar) |
| **Ctrl + B** ou **Ctrl + /** | Abrir a barra de busca em alguns contextos |

*(Outros atalhos podem aparecer no menu Ajuda ou nas configurações do sistema.)*

---

## 5. Problemas comuns

| Situação | O que fazer |
|----------|-------------|
| Esqueci a senha | Pedir ao administrador para redefinir ou usar o link “Esqueci a senha” (se configurado). |
| Tela em inglês | Ir em **Minha Conta** → **Idioma** → **Português (Brasil)** e salvar. |
| Não encontro um menu | Usar o **campo de busca** no topo e digitar o nome da tela ou relatório. |
| Não consigo editar um documento | Pode ser restrição de permissão; falar com o administrador. |
| Sistema lento ou fora do ar | Em desenvolvimento: verificar se o servidor está rodando (`bench start`). Em produção: contatar o suporte. |

---

## 6. Suporte e documentação

- **Administrador do sistema:** usuário com perfil Administrator (gerencia usuários, permissões e configurações).
- **Documentação do projeto:** na pasta do projeto, arquivos como PROPOSITO.md, PLANO_ACAO.md, CRONOGRAMA.md e OBJETIVO_NEXCORE_IXC.md descrevem o propósito e o plano do NexCore.
- **Credenciais padrão (apenas desenvolvimento):** Administrator / admin123 – **trocar em produção.**

---

**Última atualização:** conforme o sistema for ganhando novos módulos (Clientes, Faturamento, Ordens, etc.), este guia deve ser atualizado com as telas e fluxos principais de cada um.

**Arquivos relacionados:** PLANO_ACAO.md | CRONOGRAMA.md | COMO_DEIXAR_SISTEMA_NEXCORE.md
