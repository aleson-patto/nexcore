# Objetivo NexCore – Código ERPNext, Layout NexCore/IXC

**Começar do zero com a ideia certa.**

---

## Nosso propósito

Construir um **ERP com identidade NexCore/IXC** (gestão para provedores, faturamento, clientes, ordens) usando o **Frappe/ERPNext como base de código e ideias**, mas com **layout e design próprios** (NexCore/IXC), **não** a interface padrão do ERPNext. Pode rodar em **PostgreSQL** (e, se quiser, usar também um site em MariaDB com ERPNext como referência).

---

## O que você quer (resumo)

| Parte | O que usar | O que NÃO fazer |
|-------|------------|------------------|
| **Código / motor / funcionalidade** | **ERPNext** (Frappe) como base | Não reinventar a roda |
| **Layout / design / identidade visual** | **NexCore/IXC** – seu próprio visual | **Não** copiar o layout padrão do ERPNext |

Ou seja:

- **Backend / lógica / módulos:** aproveitar o ERPNext (gestão, vendas, faturamento, estoque, etc.).
- **Cara do sistema:** layout e design **NexCore/IXC** – identidade própria, não a interface padrão do ERPNext.

---

## O que estava errado antes

- Foi feita uma cópia do ambiente padrão (Frappe + apps vazios) com a **mesma cara** do Frappe/ERPNext.
- O que você quer é: **mesmo “motor” (ERPNext), outra “carroceria” (layout NexCore/IXC).**

---

## Referência de “layout NexCore/IXC”

- **IXC** = ERP para provedores (ISP) no Brasil – gestão de clientes, financeiro, faturamento, ordens de serviço.
- **NexCore/IXC** aqui = a **ideia/design** desse tipo de sistema (organização de telas, fluxos, estilo visual), aplicada à sua marca **NexCore**, usando ERPNext por baixo.

Não é clonar o IXC pixel a pixel; é ter um **layout e fluxo inspirados** nesse tipo de sistema (provedor/ERP Brasil), com identidade **NexCore**.

---

## Pode ser em PostgreSQL? (sem MariaDB)

**Sim.** Você pode ficar **só em PostgreSQL** e não usar MariaDB. O trade-off é este:

| Caminho | Banco | O que você tem |
|--------|--------|-----------------|
| **A) Frappe + apps próprios** | **PostgreSQL** | Frappe + seus apps (nexcore, nexisp, etc.) com **layout NexCore/IXC**. Você usa o ERPNext como **referência de ideias/módulos** e implementa ou adapta em cima do Frappe. Tudo em PostgreSQL (o que você já tem). |
| **B) ERPNext “completo”** | MariaDB | Instala o app **ERPNext** oficial (todos os módulos prontos). Exige **MariaDB**. Depois você só troca o tema/layout para NexCore/IXC. |
| **C) ERPNext em PostgreSQL (experimental)** | PostgreSQL | Projeto comunitário **frappe_pg** ou config manual para rodar ERPNext em PostgreSQL. Possível, mas **não oficial**; algumas partes podem dar trabalho ou não funcionar iguais. |

**Recomendaçao se quiser só PostgreSQL:**  
Seguir o **caminho A**: manter o site atual em **PostgreSQL** (nexcore.localhost), usar **Frappe** como base e ir construindo/adaptando módulos (clientes, faturamento, ordens, etc.) com **layout NexCore/IXC**. O ERPNext entra como **fonte de ideias e estrutura**, não como app instalado. Assim você não depende de MariaDB e nem de soluções experimentais.

---

## Como fazer na prática (visão geral)

### 1. Base: Frappe + referência ERPNext

- **Se ficar em PostgreSQL (caminho A):** usar o **site que você já tem** (nexcore.localhost, PostgreSQL). Não instalar o app ERPNext; usar o **Frappe** + seus apps e desenhar os módulos com inspiração no ERPNext (DocTypes, workflows, relatórios), com **layout NexCore/IXC**.
- **Se quiser ERPNext completo (caminho B):** aí sim exige **MariaDB**: novo site com MariaDB, instalar ERPNext, depois aplicar tema NexCore/IXC.

### 2. Camada de apresentação: tema NexCore/IXC

- **Não** usar o tema padrão do ERPNext como “cara” final.
- Criar um **tema/app de frontend** que:
  - Troca cores, tipografia, logos, ícones (identidade NexCore).
  - Reorganiza layout (sidebar, cabeçalho, dashboards) no estilo NexCore/IXC.
  - Pode esconder/agrupar módulos e menus do jeito que fizer sentido para o fluxo NexCore/IXC (ex.: foco em faturamento, clientes, ordens de serviço).

### 3. Resultado almejado

- **Por dentro:** ERPNext (código, banco, relatórios, regras de negócio).
- **Por fora:** sistema com **layout e identidade NexCore/IXC**, não a interface padrão do ERPNext.

---

## Próximos passos sugeridos (começar do zero)

**Se optar por PostgreSQL (sem MariaDB) – caminho A:**

1. **Usar o ambiente que você já tem**
   - Site **nexcore.localhost** em **PostgreSQL** (já criado).
   - Frappe + apps nexcore, nexisp, nexmind, nexstore, nextalk, nexflow.
   - Não instalar o app ERPNext; usar o ERPNext como **referência** (estrutura de módulos, DocTypes, fluxos) e ir implementando/adaptando nos seus apps.

2. **Definir referência de layout NexCore/IXC**
   - Telas do IXC ou mockups que você queira usar como **referência de layout** (não de código).
   - Definir: cores, tipo de menu, tipo de dashboard, organização das páginas principais (ex.: Início, Clientes, Faturamento, Ordens).

3. **Criar tema NexCore (frontend)**
   - App ou tema que sobrescreve CSS/JS e, onde possível, templates do desk.
   - Aplicar no site atual (nexcore.localhost).
   - Ajustar até o **layout** ficar no estilo NexCore/IXC.

4. **Ajustar conteúdo e textos**
   - Tradução pt-BR onde faltar.
   - Trocar “Built on Frappe” / branding por **NexCore** (respeitando licenças).

---

## Resumo em uma frase

**Usar ERPNext como código fonte e construir por cima um layout/design NexCore/IXC, em vez de deixar a interface padrão do ERPNext.**

---

## Podemos usar os dois? (PostgreSQL e MariaDB)

**Sim.** No **mesmo bench** você pode ter os dois bancos, em **sites diferentes**:

| Site              | Banco      | Uso sugerido |
|-------------------|------------|--------------|
| **nexcore.localhost** (já existe) | **PostgreSQL** | NexCore com **layout NexCore/IXC** – seus apps (nexcore, nexisp, etc.), tema customizado, produção ou desenvolvimento principal. |
| **outro site** (ex.: erpnext.localhost) | **MariaDB** | Instalar o **ERPNext** completo – usar como referência, copiar ideias/módulos ou integrar o que fizer sentido no site PostgreSQL. |

**Como fica na prática:**

1. **PostgreSQL** – Site atual (nexcore.localhost): identidade NexCore/IXC, seus módulos, tudo que você quer como “cara” do sistema.
2. **MariaDB** – Novo site: instala ERPNext nesse site; você usa para estudar o código, relatórios, DocTypes, e levar o que quiser para o site NexCore (PostgreSQL).

Os dois sites rodam no mesmo `bench start`; você acessa um ou outro pela URL (ex.: `http://nexcore.localhost:8000` e `http://erpnext.localhost:8000`). Assim você **usa os dois**: PostgreSQL para o NexCore e MariaDB para o ERPNext quando quiser.

---

**Resumo:** Pode ser **só PostgreSQL**, ou **PostgreSQL + MariaDB** (dois sites no mesmo bench). O arquivo **OBJETIVO_NEXCORE_IXC.md** está atualizado com essa opção.
