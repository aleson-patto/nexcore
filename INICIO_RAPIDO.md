# 🚀 INÍCIO RÁPIDO - NEXCORE

**Comece aqui para instalar o sistema NEXCORE**

---

## ✅ O QUE JÁ FOI CRIADO

### **Estrutura Base:**
- ✅ Pasta `D:\NOVO ERP` criada
- ✅ 6 apps preparados (nexcore, nexisp, nexmind, nexstore, nextalk, nexflow)
- ✅ Documentação completa
- ✅ Scripts de instalação
- ✅ Guias detalhados

### **Documentação Disponível:**
1. **GUIA_COMPLETO_INSTALACAO.md** - Guia passo a passo detalhado
2. **INSTALACAO_AUTOMATIZADA.md** - Detalhes da instalação automatizada
3. **MEMORIA_ATIVIDADES.md** - Registro de todas as atividades
4. **ESTRUTURA_COMPLETA.md** - Estrutura de diretórios
5. **PLANO_IMPLEMENTACAO_NEXCORE.md** - Plano de implementação

---

## 🎯 PRÓXIMO PASSO: INSTALAR WSL2

### **Opção 1: Instalação Manual (Recomendado para primeira vez)**

1. **Abra PowerShell como Administrador:**
   - Clique com botão direito no PowerShell
   - Selecione "Executar como administrador"

2. **Instale WSL2:**
   ```powershell
   wsl --install
   ```

3. **Reinicie o computador** (obrigatório!)

4. **Após reiniciar, abra Ubuntu:**
   - Procure "Ubuntu" no menu Iniciar
   - Configure usuário e senha

5. **Siga o GUIA_COMPLETO_INSTALACAO.md** para continuar

---

### **Opção 2: Usar Script Automatizado**

1. **Abra PowerShell como Administrador**

2. **Execute o script:**
   ```powershell
   cd "D:\NOVO ERP\scripts"
   .\instalar-nexcore.ps1
   ```

3. **Siga as instruções na tela**

---

## 📋 CHECKLIST DE INSTALAÇÃO

### **ETAPA 1: WSL2 e Ubuntu**
- [ ] WSL2 instalado
- [ ] Ubuntu instalado
- [ ] Usuário e senha configurados

### **ETAPA 2: PostgreSQL**
- [ ] PostgreSQL instalado
- [ ] Serviço rodando
- [ ] Banco `nexcore_db` criado
- [ ] Senha configurada

### **ETAPA 3: Frappe Framework**
- [ ] Dependências instaladas
- [ ] Node.js 18 instalado
- [ ] Frappe Bench instalado

### **ETAPA 4: Bench e Apps**
- [ ] Bench criado
- [ ] 6 apps criados
- [ ] Site criado
- [ ] Apps instalados

### **ETAPA 5: Sistema Funcionando**
- [ ] Sistema acessível em http://localhost:8000
- [ ] Login funcionando

---

## 🔑 CREDENCIAIS PADRÃO

### **PostgreSQL:**
- Usuário: `postgres`
- Senha: `nexcore123`
- Database: `nexcore_db`

### **NexCore:**
- URL: http://localhost:8000
- Usuário: `Administrator`
- Senha: `admin123`

**⚠️ Altere essas senhas em produção!**

---

## 📞 SUPORTE

Se encontrar problemas:
1. Consulte **GUIA_COMPLETO_INSTALACAO.md** - Seção "Problemas Comuns"
2. Verifique **MEMORIA_ATIVIDADES.md** para histórico
3. Verifique logs: `bench --site nexcore.localhost logs`

---

## 🎯 STATUS ATUAL

- 🟢 **Estrutura base:** Criada
- 🟡 **WSL2:** Precisa instalar
- ⏳ **Próximo passo:** Instalar WSL2 e seguir guia

---

**Comece agora:** Abra PowerShell como Administrador e execute `wsl --install`
