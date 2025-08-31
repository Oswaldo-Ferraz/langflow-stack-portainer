# 🔐 CONFIGURAÇÃO DE VARIÁVEIS DE AMBIENTE PARA PORTAINER

## ⚠️ IMPORTANTE: Configure essas variáveis no Portainer ANTES do deploy!

### No Portainer, vá em: Stacks → Environment variables

```bash
# === CREDENCIAIS OBRIGATÓRIAS ===
POSTGRES_USER=langflow
POSTGRES_PASSWORD=SUA_SENHA_SUPER_SEGURA_POSTGRES_AQUI
POSTGRES_DB=langflow

LANGFLOW_SUPERUSER=admin
LANGFLOW_SUPERUSER_PASSWORD=SUA_SENHA_SUPER_SEGURA_LANGFLOW_AQUI
LANGFLOW_SECRET_KEY=sua-chave-secreta-muito-longa-e-complexa-aqui

PGADMIN_EMAIL=seu-email@exemplo.com
PGADMIN_PASSWORD=SUA_SENHA_SUPER_SEGURA_PGADMIN_AQUI

# === CHAVES DE API (OPCIONAL) ===
OPENAI_API_KEY=sk-proj-sua-chave-openai-aqui
ANTHROPIC_API_KEY=sk-ant-sua-chave-anthropic-aqui
GOOGLE_API_KEY=sua-chave-google-aqui
HUGGINGFACE_API_KEY=hf_sua-chave-huggingface-aqui

# === CONFIGURAÇÕES OPCIONAIS ===
LANGFLOW_AUTO_LOGIN=false
```

## 🚀 COMO USAR NO PORTAINER:

### 1. Criar Stack via Repository:
- Stacks → Add stack
- Build method: **Repository**
- Repository URL: `https://github.com/SEU-USUARIO/langflow-stack`
- Repository reference: `refs/heads/main`
- Compose path: `docker-compose.public.yml`

### 2. Configurar Environment Variables:
Cole as variáveis acima na seção "Environment variables"

### 3. Deploy!

## 🔑 CREDENCIAIS PADRÃO (ALTERE IMEDIATAMENTE!):

### LangFlow:
- Usuário: valor de `LANGFLOW_SUPERUSER`
- Senha: valor de `LANGFLOW_SUPERUSER_PASSWORD`

### PgAdmin:
- Email: valor de `PGADMIN_EMAIL`
- Senha: valor de `PGADMIN_PASSWORD`

### PostgreSQL:
- Usuário: valor de `POSTGRES_USER`
- Senha: valor de `POSTGRES_PASSWORD`
- Database: valor de `POSTGRES_DB`

## ✅ ACESSOS:
- LangFlow: `http://seu-servidor:7860`
- PgAdmin: `http://seu-servidor:8080`

## 🛡️ SEGURANÇA:
- ✅ Todas as credenciais são variáveis de ambiente
- ✅ Nenhuma senha hardcoded no repositório
- ✅ Valores padrão são placeholders seguros
- ✅ Configuração via Portainer Environment Variables
