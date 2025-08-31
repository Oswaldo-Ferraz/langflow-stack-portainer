# LangFlow Stack no Portainer

## Como criar a stack no Portainer:

### 1. Acessar o Portainer
- Abra seu Portainer no navegador
- Faça login com suas credenciais

### 2. Criar Nova Stack
- Vá para **Stacks** no menu lateral
- Clique em **+ Add stack**
- Defina um nome para a stack (ex: "langflow-stack")

### 3. Configurar a Stack

#### Opção A: Upload do arquivo docker-compose.yml
- Escolha **Upload** na seção "Build method"
- Faça upload do arquivo `docker-compose.yml`

#### Opção B: Copy-paste do conteúdo
- Escolha **Web editor** na seção "Build method"
- Cole o conteúdo do arquivo `docker-compose.yml`

### 4. Variáveis de Ambiente (opcional)
Na seção **Environment variables**, você pode definir:

```
LANGFLOW_SUPERUSER=admin
LANGFLOW_SUPERUSER_PASSWORD=suasenhasegura
POSTGRES_PASSWORD=suasenhapostgres
PGADMIN_DEFAULT_PASSWORD=suasenhapadmin
```

### 5. Deploy da Stack
- Clique em **Deploy the stack**
- Aguarde o deploy completar

## Serviços Disponíveis

Após o deploy, você terá acesso aos seguintes serviços:

| Serviço | Porta | URL | Descrição |
|---------|-------|-----|-----------|
| LangFlow | 80 | http://seu-servidor | Interface principal (via Nginx) |
| PgAdmin | 8080 | http://seu-servidor:8080 | Gerenciamento do PostgreSQL |
| PostgreSQL | 5432 | - | Banco de dados (interno) |
| Redis | 6379 | - | Cache (interno) |

## Credenciais Padrão

### LangFlow
- Usuário: `admin`
- Senha: `admin123`

### PgAdmin
- Email: `admin@example.com`
- Senha: `admin123`

### PostgreSQL
- Usuário: `langflow`
- Senha: `langflow`
- Database: `langflow`

## ⚠️ IMPORTANTE - Segurança

**ALTERE AS SENHAS PADRÃO** antes de usar em produção!

1. No `docker-compose.yml`, altere:
   - `LANGFLOW_SUPERUSER_PASSWORD`
   - `POSTGRES_PASSWORD`
   - `PGADMIN_DEFAULT_PASSWORD`
   - `LANGFLOW_SECRET_KEY`

2. Use senhas fortes e únicas para cada serviço

## Estrutura de Volumes

Os volumes persistirão os dados mesmo se os containers forem recriados:

- `langflow_data`: Dados do LangFlow
- `postgres_data`: Banco de dados PostgreSQL
- `redis_data`: Cache Redis
- `pgadmin_data`: Configurações do PgAdmin
- `nginx_logs`: Logs do Nginx

## Troubleshooting

### Stack não inicializa
1. Verifique se todas as portas estão disponíveis
2. Confirme se o Docker tem recursos suficientes
3. Verifique os logs dos containers no Portainer

### LangFlow não carrega
1. Verifique se o PostgreSQL iniciou corretamente
2. Confirme a conectividade de rede entre os containers
3. Verifique os logs do container `langflow`

### Perda de dados
- Os volumes Docker persistem os dados automaticamente
- Para backup manual, export os volumes via Portainer

## Atualizações

O Watchtower está incluído para atualizações automáticas diárias.
Para desabilitar, remova o serviço `watchtower` do docker-compose.yml.

## Logs

Acesse os logs de qualquer container através do Portainer:
1. Vá para **Containers**
2. Clique no container desejado
3. Clique em **Logs**
