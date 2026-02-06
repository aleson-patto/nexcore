
```

#### **2. Abrir Ubuntu/WSL:**
```bash
# Atualizar sistema
sudo apt update && sudo apt upgrade -y

# Instalar dependências
sudo apt install -y python3-pip python3-dev python3-venv \
    mariadb-server redis-server git curl

# Instalar Node.js (via nvm)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install 18
nvm use 18

# Instalar Frappe Bench
pip3 install frappe-bench

# Criar bench
cd /mnt/d
bench init nexcore-bench --frappe-branch version-15

# Entrar no bench
cd nexcore-bench

# Criar site
bench new-site nexcore.localhost

# Criar apps
bench new-app nexcore
bench new-app nexisp
bench new-app nexmind
bench new-app nexstore
bench new-app nextalk
bench new-app nexflow

# Instalar apps no site
bench --site nexcore.localhost install-app nexcore
bench --site nexcore.localhost install-app nexisp
bench --site nexcore.localhost install-app nexmind
bench --site nexcore.localhost install-app nexstore
bench --site nexcore.localhost install-app nextalk
bench --site nexcore.localhost install-app nexflow

# Iniciar servidor de desenvolvimento
bench start
```

---

### **Opção 2: Instalação Nativa Windows (Mais Complexa)**

#### **1. Instalar MariaDB:**
- Baixar: https://mariadb.org/download/
- Instalar e configurar

#### **2. Instalar Redis:**
- Baixar: https://github.com/microsoftarchive/redis/releases
- Ou usar WSL2

#### **3. Instalar Frappe Bench:**
```powershell
# Criar ambiente virtual
python -m venv venv
.\venv\Scripts\activate

# Instalar frappe-bench
pip install frappe-bench

# Criar bench (pode ter problemas no Windows)
bench init nexcore-bench --frappe-branch version-15
```

**⚠️ Nota:** Frappe Framework funciona melhor no Linux. Recomendo usar WSL2.

---

## 📦 ESTRUTURA APÓS INSTALAÇÃO

```
nexcore-bench/
├── apps/
│   ├── frappe/          # Framework base
│   ├── nexcore/         # Control Plane
│   ├── nexisp/          # ERP ISP
│   ├── nexmind/         # IA
│   ├── nexstore/        # E-commerce
│   ├── nextalk/         # Comunicação
│   └── nexflow/         # Automação
├── sites/
│   └── nexcore.localhost/
├── config/
└── env/
```

---

## 🔧 CONFIGURAÇÃO INICIAL

### **1. Configurar Banco de Dados:**
```bash
# Editar site_config.json
bench --site nexcore.localhost set-config db_host localhost
bench --site nexcore.localhost set-config db_port 3306
bench --site nexcore.localhost set-config db_name nexcore
bench --site nexcore.localhost set-config db_user root
bench --site nexcore.localhost set-config db_password sua_senha
```

### **2. Migrar Banco de Dados:**
```bash
bench --site nexcore.localhost migrate
```

### **3. Criar Usuário Administrador:**
```bash
bench --site nexcore.localhost console
```

No console Python:
```python
import frappe
frappe.connect()
user = frappe.get_doc({
    "doctype": "User",
    "email": "admin@nexcore.com",
    "first_name": "Admin",
    "last_name": "NexCore",
    "send_welcome_email": 0
})
user.new_password = "admin123"
user.insert()
frappe.db.commit()
```

---

## 🚀 INICIAR SISTEMA

```bash
# Modo desenvolvimento
bench start

# Modo produção
bench serve --port 8000

# Acessar
# http://localhost:8000
```

---

## 📝 PRÓXIMOS PASSOS

1. ✅ Instalar Frappe Framework
2. ✅ Criar bench
3. ✅ Criar apps
4. ⏳ Adaptar módulos do ERPNext
5. ⏳ Implementar funcionalidades específicas

---

## ⚠️ NOTAS IMPORTANTES

- **WSL2 é altamente recomendado** para desenvolvimento
- Frappe Framework funciona melhor no Linux
- Use MariaDB ou PostgreSQL (MySQL não é recomendado)
- Mantenha sempre atualizado: `bench update`

---

**Status:** 🟡 Aguardando instalação do Frappe Framework
