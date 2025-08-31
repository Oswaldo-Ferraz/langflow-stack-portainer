-- Script de inicialização do PostgreSQL para LangFlow
-- Este arquivo será executado automaticamente quando o container PostgreSQL inicializar

-- Criar extensões úteis para LangFlow
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- Configurar timezone
SET timezone = 'America/Sao_Paulo';

-- Criar índices otimizados para LangFlow (serão criados depois das tabelas)
-- Os índices específicos serão criados automaticamente pelo LangFlow
