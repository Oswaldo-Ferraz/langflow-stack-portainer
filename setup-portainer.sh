#!/bin/bash

# Script de setup para LangFlow Stack no Portainer

echo "🚀 Setup do LangFlow Stack para Portainer"
echo "=========================================="

# Verificar se os arquivos necessários existem
if [ ! -f "docker-compose.yml" ]; then
    echo "❌ Erro: docker-compose.yml não encontrado!"
    exit 1
fi

if [ ! -f "nginx/nginx.conf" ]; then
    echo "❌ Erro: nginx/nginx.conf não encontrado!"
    exit 1
fi

echo "✅ Arquivos necessários encontrados"

# Criar diretórios necessários se não existirem
mkdir -p flows logs init-scripts

echo "✅ Diretórios criados"

# Verificar se o Docker está rodando
if ! docker --version > /dev/null 2>&1; then
    echo "❌ Erro: Docker não está instalado ou não está rodando!"
    exit 1
fi

echo "✅ Docker está disponível"

# Testar a stack localmente (opcional)
read -p "🤔 Deseja testar a stack localmente antes de usar no Portainer? (y/n): " test_local

if [ "$test_local" = "y" ] || [ "$test_local" = "Y" ]; then
    echo "🧪 Testando stack localmente..."
    
    # Fazer pull das imagens
    echo "📥 Baixando imagens Docker..."
    docker-compose pull
    
    # Iniciar a stack
    echo "🚀 Iniciando stack..."
    docker-compose up -d
    
    # Aguardar serviços iniciarem
    echo "⏳ Aguardando serviços iniciarem (60s)..."
    sleep 60
    
    # Verificar status
    echo "📊 Status dos serviços:"
    docker-compose ps
    
    # Testar conectividade
    echo "🔍 Testando conectividade..."
    if curl -f http://localhost > /dev/null 2>&1; then
        echo "✅ LangFlow está acessível em http://localhost"
    else
        echo "⚠️  LangFlow pode não estar totalmente inicializado ainda"
    fi
    
    if curl -f http://localhost:8080 > /dev/null 2>&1; then
        echo "✅ PgAdmin está acessível em http://localhost:8080"
    else
        echo "⚠️  PgAdmin pode não estar totalmente inicializado ainda"
    fi
    
    echo ""
    echo "📋 Informações de acesso:"
    echo "  LangFlow: http://localhost (admin/admin123)"
    echo "  PgAdmin:  http://localhost:8080 (admin@example.com/admin123)"
    echo ""
    
    read -p "✋ Pressione Enter para parar os serviços locais..."
    docker-compose down
    echo "🛑 Serviços locais parados"
fi

# Preparar arquivos para Portainer
echo ""
echo "📦 Preparando arquivos para Portainer..."

# Criar arquivo tar.gz com todos os arquivos necessários
tar -czf langflow-portainer-stack.tar.gz \
    docker-compose.yml \
    nginx/ \
    PORTAINER_SETUP.md \
    flows/ \
    logs/ \
    init-scripts/

echo "✅ Arquivo langflow-portainer-stack.tar.gz criado"

echo ""
echo "🎉 Setup concluído!"
echo ""
echo "📋 Próximos passos:"
echo "1. Faça upload do arquivo 'langflow-portainer-stack.tar.gz' para seu servidor"
echo "2. Extraia o arquivo: tar -xzf langflow-portainer-stack.tar.gz"
echo "3. Siga as instruções no arquivo PORTAINER_SETUP.md"
echo ""
echo "⚠️  LEMBRE-SE: Altere as senhas padrão antes de usar em produção!"
echo ""
echo "📚 Documentação completa: PORTAINER_SETUP.md"
