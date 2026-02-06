# Plano de ação – NexCore

Plano de ação para atingir o propósito: ERP com identidade NexCore/IXC, base Frappe/ERPNext, layout próprio.

---

## Fase 1 – Ambiente e referência (base)

| # | Ação | Entregável | Responsável |
|---|------|------------|-------------|
| 1.1 | Manter site nexcore.localhost (PostgreSQL) estável e acessível | Site no ar, backup do banco | Equipe técnica |
| 1.2 | (Opcional) Instalar MariaDB no WSL e criar site erpnext.localhost com ERPNext | Site ERPNext acessível para consulta | Equipe técnica |
| 1.3 | Definir referência de layout NexCore/IXC (telas IXC, mockups ou lista de requisitos) | Documento ou pasta com referências (imagens, lista de telas, cores) | Gestor do produto / Dono do negócio |
| 1.4 | Listar módulos prioritários (ex.: Clientes, Faturamento, Ordens de serviço, Financeiro) | Lista priorizada de módulos para Fase 3 | Gestor do produto |

### Recomendações para a Fase 1 (ordem sugerida)

1. **Fazer primeiro (obrigatório)**  
   - **1.1** – Confirmar que o site **nexcore.localhost** está no ar e acessível (`bench start`, abrir http://localhost:8000). Se quiser, fazer um backup do banco PostgreSQL (comando `bench backup` ou export do `nexcore_db`).  
   - **1.3** – Definir a **referência de layout NexCore/IXC**: reunir telas do IXC, prints, ou uma lista simples (ex.: “menu à esquerda”, “dashboard com cards”, “cores X e Y”). Isso guia toda a Fase 2.  
   - **1.4** – Listar os **módulos prioritários** (ex.: 1º Clientes, 2º Faturamento, 3º Ordens de serviço). Uma lista numerada já basta; define o que será construído na Fase 3.

2. **Fazer depois (opcional)**  
   - **1.2** – Instalar MariaDB e criar site com ERPNext **só se** você quiser um ambiente de referência para copiar ideias/estrutura. Se preferir trabalhar só com PostgreSQL e documentação do ERPNext, pode pular a 1.2.

**Resumo:** na Fase 1 o mais importante é **ter o site estável**, **saber como você quer o layout (referência)** e **saber quais módulos fazer primeiro**. O ERPNext em MariaDB é opcional.

---

## Fase 2 – Layout e identidade NexCore/IXC

| # | Ação | Entregável | Responsável |
|---|------|------------|-------------|
| 2.1 | Ajustar identidade no sistema (nome NexCore, logo, favicon, idioma pt-BR) | Sistema com marca NexCore e pt-BR | Equipe técnica |
| 2.2 | Criar ou ajustar tema CSS (sidebar, cores, botões, cards) no estilo NexCore/IXC | Tema aplicado no site | Equipe técnica |
| 2.3 | Definir estrutura de menu e workspaces (Início, Clientes, Faturamento, etc.) | Menu e workspaces configurados | Equipe técnica + Gestor |
| 2.4 | Trocar/ocultar branding “Built on Frappe” conforme licença | Rodapé e branding NexCore | Equipe técnica |

---

## Fase 3 – Módulos e funcionalidades

| # | Ação | Entregável | Responsável |
|---|------|------------|-------------|
| 3.1 | Para cada módulo prioritário: desenhar DocTypes e fluxos (usando ERPNext como referência se houver site MariaDB) | Especificação ou desenho dos módulos | Gestor + Equipe técnica |
| 3.2 | Implementar ou adaptar módulos nos apps (nexcore, nexisp, etc.) no site PostgreSQL | Módulos funcionando no nexcore.localhost | Equipe técnica |
| 3.3 | Configurar permissões e perfis de usuário (admin, operador, etc.) | Roles e permissões definidos | Equipe técnica |
| 3.4 | Testes de uso (cadastro, relatórios, fluxos principais) | Lista de testes e correções | Equipe técnica / QA |

---

## Fase 4 – Documentação e uso

| # | Ação | Entregável | Responsável |
|---|------|------------|-------------|
| 4.1 | Atualizar e manter o **Guia de uso do sistema** (acesso, telas principais, tarefas comuns) | GUIA_USO_SISTEMA.md atualizado | Equipe técnica / Suporte |
| 4.2 | Documentar procedimentos operacionais (ex.: como faturar, como cadastrar cliente) | Procedimentos ou vídeos curtos | Gestor / Suporte |
| 4.3 | Treinamento dos usuários (se aplicável) | Sessões de treinamento e material | Gestor / Suporte |

---

## Resumo por fase

| Fase | Foco | Resultado esperado |
|------|------|--------------------|
| **1** | Ambiente e referência | Site estável, referência de layout definida, prioridade de módulos |
| **2** | Layout NexCore/IXC | Sistema com cara NexCore/IXC (tema, menu, identidade) |
| **3** | Módulos | Módulos principais implementados e testados |
| **4** | Documentação e uso | Guia de uso, procedimentos e usuários treinados |

---

## Acompanhamento

- Revisar este plano em reuniões de acompanhamento (ex.: semanal ou quinzenal).
- Atualizar o **CRONOGRAMA.md** com datas reais conforme o avanço.
- Manter o **PROPOSITO.md** e o **OBJETIVO_NEXCORE_IXC.md** como referência de objetivo.

**Arquivos relacionados:** CRONOGRAMA.md | GUIA_USO_SISTEMA.md | OBJETIVO_NEXCORE_IXC.md | PROPOSITO.md
