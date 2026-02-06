# Documentação NexCore – Completa

**Última atualização:** Fevereiro 2026  
**Projeto:** ERP NexCore/IXC – base Frappe/ERPNext, layout e identidade próprios.

---

## Índice

1. [Visão geral e propósito](#1-visão-geral-e-propósito)
2. [Produtos e apps](#2-produtos-e-apps)
3. [Objetivo e estratégia (PostgreSQL / MariaDB)](#3-objetivo-e-estratégia)
4. [Instalação e ambiente](#4-instalação-e-ambiente)
5. [Estrutura do projeto](#5-estrutura-do-projeto)
6. [Identidade NexCore (logo, nome, pt-BR)](#6-identidade-nexcore)
7. [Tema e layout (CSS, visual)](#7-tema-e-layout)
8. [Uso do sistema (acesso, navegação, tarefas)](#8-uso-do-sistema)
9. [Plano de ação (Fases 1–4)](#9-plano-de-ação)
10. [Cronograma e módulos prioritários](#10-cronograma-e-módulos)
11. [Referência de layout e checklist Fase 1](#11-referência-de-layout)
12. [Após reiniciar / Recriar bench](#12-após-reiniciar--recriar-bench)
13. [Credenciais e caminhos](#13-credenciais-e-caminhos)
14. [Índice de todos os arquivos do projeto](#14-índice-de-todos-os-arquivos)

---

## 1. Visão geral e propósito

**Em uma frase:**  
Construir um **ERP com identidade e layout NexCore/IXC**, usando **Frappe/ERPNext como base de código**, **sem** copiar a interface padrão do ERPNext.

**Detalhando:**
- **Base técnica:** Frappe (framework) + inspiração/referência em ERPNext (módulos, lógica).
- **Cara do sistema:** layout e design **NexCore/IXC** (ERP para provedor no Brasil, com sua marca).
- **Banco:** PostgreSQL no site principal; opcionalmente MariaDB em outro site para ERPNext como referência.

**O que não estamos fazendo:** clonar o ERPNext igual; reinventar tudo do zero sem usar Frappe/ERPNext.  
**O que estamos fazendo:** um sistema que **parece e se organiza** como NexCore/IXC e **funciona** em cima do que o Frappe/ERPNext já oferece (adaptado e com tema próprio).

📄 **Arquivos:** [PROPOSITO.md](PROPOSITO.md) | [OBJETIVO_NEXCORE_IXC.md](OBJETIVO_NEXCORE_IXC.md)

---

## 2. Produtos e apps

| App      | Função |
|----------|--------|
| **nexcore** | Control Plane – Sistema central, tema, identidade |
| **nexisp**  | ERP para Provedores de Internet (ISP) |
| **nexmind** | Agente cognitivo / IA |
| **nexstore**| E-Commerce / Varejo |
| **nextalk** | Comunicação / Chat |
| **nexflow** | Automação / Workflows |

Todos rodam sobre o **Frappe** no mesmo bench; o site principal (ex.: nexcore.localhost) usa PostgreSQL.

📄 **Arquivo:** [README.md](README.md)

---

## 3. Objetivo e estratégia

- **Código / motor:** aproveitar ERPNext (gestão, vendas, faturamento, estoque) como base ou referência.
- **Layout / design:** NexCore/IXC – identidade própria, **não** a interface padrão do ERPNext.

**PostgreSQL só (caminho A):** Site nexcore.localhost em PostgreSQL, Frappe + seus apps, tema NexCore/IXC; ERPNext como referência de ideias, sem instalar o app.  
**PostgreSQL + MariaDB (opcional):** Dois sites no mesmo bench: um em PostgreSQL (NexCore), outro em MariaDB com ERPNext instalado para consulta/referência.

📄 **Arquivo:** [OBJETIVO_NEXCORE_IXC.md](OBJETIVO_NEXCORE_IXC.md)

---

## 4. Instalação e ambiente

**Pré-requisitos:** Python 3.10+, Node.js 18+, PostgreSQL (ou MariaDB), Redis, Git.

**Resumo (WSL/Ubuntu):**
1. Instalar dependências do sistema (python3-dev, redis, libpq-dev, etc.).
2. Node.js via NVM (18) e Yarn.
3. Bench: `pipx install frappe-bench` (Ubuntu 24 – não usar `pip install` direto).
4. Criar bench: `bench init nexcore-bench`.
5. Criar site: `bench new-site nexcore.localhost --db-type postgres --admin-password admin123` (e opções de banco).
6. Criar e instalar apps: `bench new-app nexcore`, etc.; `bench --site nexcore.localhost install-app nexcore` (e demais).
7. Subir: `cd ~/nexcore-bench && bench start`.

📄 **Arquivos:** [APOS_REINICIAR.md](APOS_REINICIAR.md) | [GUIA_COMPLETO_INSTALACAO.md](GUIA_COMPLETO_INSTALACAO.md) | [GUIA_INSTALACAO.md](GUIA_INSTALACAO.md) | [INSTALACAO_AUTOMATIZADA.md](INSTALACAO_AUTOMATIZADA.md)

---

## 5. Estrutura do projeto

```
D:\NOVO ERP\
├── README.md
├── DOCUMENTACAO_NEXCORE_COMPLETA.md   ← este arquivo
├── PROPOSITO.md, OBJETIVO_NEXCORE_IXC.md
├── PLANO_ACAO.md, CRONOGRAMA.md, MODULOS_PRIORITARIOS.md
├── GUIA_USO_SISTEMA.md, IDENTIDADE_NEXCORE.md, IDIOMA_PT-BR.md
├── COMO_DEIXAR_SISTEMA_NEXCORE.md, VISUAL_FUTURISTA_NEXCORE.md
├── APOS_REINICIAR.md, OPCAO_A_DELETAR_BENCH.md
├── REFERENCIA_LAYOUT_NEXCORE.md, FASE1_CHECKLIST.md
├── tema_nexcore\          (CSS do tema, hook, scripts)
├── referencia_layout\    (imagens, mockups)
├── apps\                 (nexcore, nexisp, nexmind, nexstore, nextalk, nexflow)
└── scripts\
```

**Bench (WSL):** `~/nexcore-bench` (ou `/home/nexcore/nexcore-bench`).

📄 **Arquivo:** [ESTRUTURA_COMPLETA.md](ESTRUTURA_COMPLETA.md) (se existir)

---

## 6. Identidade NexCore (logo, nome, pt-BR)

**Idioma pt-BR:** System Settings → Language → **Português (Brasil)**. Ou por usuário: Minhas Configurações → Idioma.

**Nome e branding:**
- **Company:** Company Name = NexCore, Abbreviation = NEX, Default Currency = BRL.
- **System Settings:** App Name / System Name = NexCore; desabilitar branding padrão se desejado.
- **Logo e favicon:** Website Settings (ou System Settings) → upload da logo e do favicon NexCore.

📄 **Arquivos:** [IDENTIDADE_NEXCORE.md](IDENTIDADE_NEXCORE.md) | [IDIOMA_PT-BR.md](IDIOMA_PT-BR.md)

---

## 7. Tema e layout (CSS, visual)

O tema NexCore é um CSS customizado no app **nexcore**:
- **Arquivo:** `nexcore/public/css/nexcore_theme.css` (no bench).
- **Hook (hooks.py):** `app_include_css = ["/assets/nexcore/css/nexcore_theme.css"]`.
- Cores, sidebar escura, botões e cards no estilo NexCore (variáveis CSS em `nexcore_theme.css`).

**Aplicar/ajustar:** copiar o CSS do projeto para o bench; garantir o path no hook; `bench build --app nexcore` e `bench start`; refresh forçado (Ctrl+Shift+R).

📄 **Arquivos:** [COMO_DEIXAR_SISTEMA_NEXCORE.md](COMO_DEIXAR_SISTEMA_NEXCORE.md) | [VISUAL_FUTURISTA_NEXCORE.md](VISUAL_FUTURISTA_NEXCORE.md) | [tema_nexcore/FAZER_TEMA_APARECER.md](tema_nexcore/FAZER_TEMA_APARECER.md) | [tema_nexcore/CORRIGIR_404_CSS.md](tema_nexcore/CORRIGIR_404_CSS.md)

---

## 8. Uso do sistema (acesso, navegação, tarefas)

**Acesso:** URL (ex.: http://localhost:8000), usuário e senha (ex.: Administrator / admin123 em desenvolvimento).

**Navegação:**
- **Barra superior:** menu (☰), Awesome Bar (busca), notificações, Ajuda, avatar (Minha Conta / Sair).
- **Menu lateral:** módulos e workspaces; item em destaque = tela atual.
- **Área principal:** lista, formulário, relatório ou dashboard; **+ Novo** e **Editar** para documentos.

**Tarefas comuns:** alterar senha (Minha Conta → Redefinir Senha), editar perfil, definir idioma pt-BR, abrir documento pela busca, criar registro (+ Novo), sair (avatar → Sair).

**Atalhos:** Ctrl+G (foco na busca).

📄 **Arquivo:** [GUIA_USO_SISTEMA.md](GUIA_USO_SISTEMA.md)

---

## 9. Plano de ação (Fases 1–4)

| Fase | Foco | Entregável principal |
|------|------|----------------------|
| **1** | Ambiente e referência | Site estável, referência de layout definida, prioridade de módulos |
| **2** | Layout NexCore/IXC | Tema e identidade aplicados (nome, logo, tema CSS, menu) |
| **3** | Módulos e funcionalidades | Módulos prioritários implementados e testados |
| **4** | Documentação e uso | Guia de uso atualizado, procedimentos, treinamento |

**Fase 1 (obrigatório):** 1.1 Site estável e backup; 1.3 Referência de layout; 1.4 Lista de módulos prioritários. 1.2 (MariaDB + ERPNext) é opcional.

📄 **Arquivo:** [PLANO_ACAO.md](PLANO_ACAO.md)

---

## 10. Cronograma e módulos prioritários

**Duração sugerida:** Fase 1 (2–3 sem), Fase 2 (2–3 sem), Fase 3 (4–8 sem), Fase 4 (1–2 sem). Total estimado: 9–16 semanas.

**Módulos prioritários (ordem sugerida):**
1. Clientes  
2. Faturamento  
3. Ordens de serviço  
4. Financeiro  
5. Planos / Produtos  

Ajuste a ordem em MODULOS_PRIORITARIOS.md e use o checklist de status.

📄 **Arquivos:** [CRONOGRAMA.md](CRONOGRAMA.md) | [MODULOS_PRIORITARIOS.md](MODULOS_PRIORITARIOS.md)

---

## 11. Referência de layout e checklist Fase 1

**Referência de layout:** definir menu (lateral/topo), dashboard (cards/tabelas/gráficos), cores (primária, sidebar, fundo), e onde estão mockups ou telas de referência (pasta referencia_layout/ ou REFERENCIA_LAYOUT_NEXCORE.md).

**Checklist Fase 1:** 1.1 Subir site, testar acesso, backup; 1.3 Preencher REFERENCIA_LAYOUT_NEXCORE.md; 1.4 Confirmar/ajustar MODULOS_PRIORITARIOS.md; 1.2 (opcional) MariaDB + ERPNext.

📄 **Arquivos:** [REFERENCIA_LAYOUT_NEXCORE.md](REFERENCIA_LAYOUT_NEXCORE.md) | [FASE1_CHECKLIST.md](FASE1_CHECKLIST.md)

---

## 12. Após reiniciar / Recriar bench

**Após reiniciar o PC:** abrir WSL, `cd ~/nexcore-bench`, `bench start`; acessar http://localhost:8000. Se algo falhar, conferir Redis, PostgreSQL e dependências (ver APOS_REINICIAR.md).

**Deletar o bench e começar do zero (Opção A):**
1. Parar o bench (Ctrl+C).
2. `rm -rf ~/nexcore-bench`.
3. O projeto em `D:\NOVO ERP` permanece; recriar o bench e o site quando quiser (ver OPCAO_A_DELETAR_BENCH.md).

📄 **Arquivos:** [APOS_REINICIAR.md](APOS_REINICIAR.md) | [OPCAO_A_DELETAR_BENCH.md](OPCAO_A_DELETAR_BENCH.md)

---

## 13. Credenciais e caminhos

| Item | Valor (desenvolvimento) |
|------|-------------------------|
| **URL** | http://localhost:8000 ou http://nexcore.localhost:8000 |
| **Login** | Administrator |
| **Senha** | admin123 (trocar em produção) |
| **Bench (WSL)** | ~/nexcore-bench |
| **Projeto (Windows)** | D:\NOVO ERP |
| **PostgreSQL** | usuário postgres, senha nexcore123, banco nexcore_db (conforme config do site) |
| **Ubuntu (WSL)** | usuário nexcore, senha nexcore123 |

**Acesso por SSH (terminal remoto):** ver [ACESSO_SSH_PROJETO.md](ACESSO_SSH_PROJETO.md) – como abrir o terminal no WSL, como acessar este PC via SSH de outro computador e como conectar a um servidor remoto no futuro.

---

## 14. Índice de todos os arquivos do projeto

Documentação principal:

| Arquivo | Conteúdo |
|---------|----------|
| **DOCUMENTACAO_NEXCORE_COMPLETA.md** | Este documento – documentação consolidada |
| **README.md** | Visão geral, estrutura, instalação resumida |
| **PROPOSITO.md** | Propósito do projeto em uma frase e detalhes |
| **OBJETIVO_NEXCORE_IXC.md** | Objetivo NexCore/IXC, PostgreSQL/MariaDB, próximos passos |
| **PLANO_ACAO.md** | Fases 1–4 e ações |
| **CRONOGRAMA.md** | Cronograma em semanas e marcos |
| **MODULOS_PRIORITARIOS.md** | Ordem e status dos módulos |
| **GUIA_USO_SISTEMA.md** | Acesso, navegação e tarefas para usuários |
| **IDENTIDADE_NEXCORE.md** | Logo, nome, pt-BR, Company, System Settings |
| **IDIOMA_PT-BR.md** | Como definir português (Brasil) |
| **COMO_DEIXAR_SISTEMA_NEXCORE.md** | Passo a passo identidade e tema |
| **VISUAL_FUTURISTA_NEXCORE.md** | Tema visual e CSS futurista |
| **REFERENCIA_LAYOUT_NEXCORE.md** | Template para definir layout (menu, cores, dashboard) |
| **FASE1_CHECKLIST.md** | Checklist da Fase 1 |
| **APOS_REINICIAR.md** | O que fazer após reiniciar e etapas de instalação |
| **OPCAO_A_DELETAR_BENCH.md** | Deletar só o bench no WSL (Opção A) |
| **ACESSO_SSH_PROJETO.md** | Acesso ao projeto: terminal WSL e SSH (local e remoto) |
| **CURSOR_CASA_PC_EMPRESA.md** | Usar Cursor no PC de casa para desenvolver no NexCore no PC da empresa (Remote SSH) |
| **VPN_ACESSO_SSH_CASA.md** | Criar VPN (Tailscale ou WireGuard) para acessar por SSH o projeto NexCore de casa |
| **CURSOR_REMOTE_TUNNELS.md** | Usar Remote Tunnels do Cursor para acessar o projeto de casa (sem VPN nem SSH) – passo a passo |
| **PROXIMO_PASSO.md** | Próximos passos (se existir) |
| **PLANO_IMPLEMENTACAO_NEXCORE.md** | Plano de implementação (se existir) |
| **GUIA_INSTALACAO.md** / **GUIA_COMPLETO_INSTALACAO.md** | Guias de instalação |
| **INSTALACAO_AUTOMATIZADA.md** | Instalação automatizada |
| **INICIO_RAPIDO.md** | Início rápido (se existir) |
| **ESTRUTURA_COMPLETA.md** | Estrutura completa do projeto (se existir) |
| **MEMORIA_ATIVIDADES.md** | Memória de atividades (se existir) |

Tema NexCore:

| Arquivo | Conteúdo |
|---------|----------|
| **tema_nexcore/nexcore_theme.css** | CSS do tema NexCore |
| **tema_nexcore/hook_line.txt** | Linha para hooks.py (app_include_css) |
| **tema_nexcore/FAZER_TEMA_APARECER.md** | Passos para o tema carregar |
| **tema_nexcore/CORRIGIR_404_CSS.md** | Corrigir 404 do CSS |
| **tema_nexcore/aplicar_tema.sh** | Script para aplicar tema no bench |

Outros:

| Pasta/arquivo | Conteúdo |
|---------------|----------|
| **apps/** | Estrutura dos apps (nexcore, nexisp, nexmind, nexstore, nextalk, nexflow) |
| **referencia_layout/** | Imagens e mockups de referência |
| **scripts/** | Scripts de instalação (ex.: instalar-nexcore.ps1) |

---

**Fim da documentação NexCore completa.**  
Para detalhes de cada tópico, use o arquivo indicado em cada seção ou na tabela do índice.
