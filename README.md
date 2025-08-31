# 🚀 LangFlow Stack - Deploy via Portainer

[![Deploy to Portainer](https://img.shields.io/badge/Deploy%20to-Portainer-blue?style=for-the-badge&logo=portainer)](https://github.com/SEU-USUARIO/langflow-stack)

## 📋 Sobre

Stack completa do LangFlow para deployment via Portainer com PostgreSQL, Redis e PgAdmin.

## ⚡ Quick Deploy

### 1. No Portainer:
- **Stacks** → **Add stack**
- **Build method**: Repository
- **Repository URL**: `https://github.com/SEU-USUARIO/langflow-stack`
- **Compose path**: `docker-compose.public.yml`

### 2. Configure as variáveis de ambiente:
```bash
POSTGRES_PASSWORD=sua-senha-postgres-segura
LANGFLOW_SUPERUSER_PASSWORD=sua-senha-langflow-segura
LANGFLOW_SECRET_KEY=sua-chave-secreta-muito-longa
PGADMIN_PASSWORD=sua-senha-pgadmin-segura
```

### 3. Deploy!

## 🛡️ Segurança

- ✅ **Zero credenciais hardcoded**
- ✅ **Todas as senhas via variáveis de ambiente**
- ✅ **Configuração segura para produção**

## � Documentação

- 📖 [Configuração de Variáveis](ENVIRONMENT_VARIABLES.md)
- 🔧 [Guia do Portainer](PORTAINER_SETUP.md)
- 🎯 [Exemplos de Flows](flows/)

## 🌟 Características

- **LangFlow**: Interface visual para IA
- **PostgreSQL**: Banco de dados robusto
- **Redis**: Cache para performance
- **PgAdmin**: Gerenciamento do banco
- **Docker**: Containerizado e escalável

## 🔗 Acessos

Após o deploy:
- **LangFlow**: `http://seu-servidor:7860`
- **PgAdmin**: `http://seu-servidor:8080`

## ⚠️ Importante

**SEMPRE** configure suas próprias senhas nas variáveis de ambiente antes do deploy em produção!

---

**📧 Dúvidas?** Abra uma issue ou consulte a documentação completa.
