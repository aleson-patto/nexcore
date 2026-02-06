# Fase 1 – Checklist

Use este checklist para concluir a Fase 1. Marque com [x] ao concluir cada item.

---

## 1.1 – Site estável e backup (obrigatório)

- [ ] **Subir o site**  
  No Ubuntu (WSL): `cd ~/nexcore-bench` e depois `bench start`. Deixar o terminal aberto.

- [ ] **Testar acesso**  
  Abrir no navegador: http://localhost:8000  
  Fazer login (Administrator / admin123) e navegar em 2–3 telas (ex.: Minha Conta, Usuários).

- [ ] **Backup do banco (recomendado)**  
  Em outro terminal WSL (com o bench parado ou em paralelo, conforme a doc do bench):
  ```bash
  cd ~/nexcore-bench
  bench --site nexcore.localhost backup
  ```
  Ou export manual do PostgreSQL (nexcore_db) se preferir. Guardar o arquivo em local seguro.

---

## 1.3 – Referência de layout NexCore/IXC (obrigatório)

- [ ] **Preencher o arquivo** [REFERENCIA_LAYOUT_NEXCORE.md](REFERENCIA_LAYOUT_NEXCORE.md):  
  Descrever como você quer o layout (menu, dashboard, cores, estilo).  
  Se tiver telas do IXC ou mockups, colocar na pasta **referencia_layout/** ou indicar o caminho no documento.

- [ ] **Definir pelo menos:**  
  - Tipo de menu (lateral esquerdo, topo, etc.)  
  - Cores principais (ex.: azul #0ea5e9, fundo branco)  
  - O que deve aparecer na tela inicial (dashboard com o quê?)

---

## 1.4 – Módulos prioritários (obrigatório)

- [ ] **Abrir e confirmar/ajustar** o arquivo [MODULOS_PRIORITARIOS.md](MODULOS_PRIORITARIOS.md).  
  A ordem sugerida já está preenchida; altere a prioridade ou os nomes dos módulos se quiser.

- [ ] **Ter uma lista clara** de “o que construir primeiro” na Fase 3 (ex.: 1º Clientes, 2º Faturamento, 3º Ordens).

---

## 1.2 – MariaDB + ERPNext (opcional)

- [ ] **Só se quiser:** instalar MariaDB no WSL, criar um novo site com MariaDB e instalar ERPNext para usar como referência.  
  Se for fazer, use o guia em **GUIA_COMPLETO_INSTALACAO.md** ou peça os passos específicos.  
  Se não for fazer, pule este item.

---

## Fase 1 concluída quando

- [x] ou [ ] 1.1 – Site verificado e (se fizer) backup feito  
- [x] ou [ ] 1.3 – Referência de layout preenchida  
- [x] ou [ ] 1.4 – Lista de módulos prioritários definida  
- [x] ou [ ] 1.2 – (Opcional) ERPNext em MariaDB, se aplicável  

Quando todos os itens obrigatórios estiverem marcados, a Fase 1 está concluída e pode seguir para a **Fase 2** (Layout e identidade NexCore/IXC).

**Próximo arquivo:** [PLANO_ACAO.md](PLANO_ACAO.md) → Fase 2
