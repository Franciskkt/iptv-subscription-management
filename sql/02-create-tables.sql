-- ==========================================
-- Projeto: IPTV Subscription Management
-- Sprint 4 - Criação das Tabelas
-- Autor: Francis Rodrigues de Oliveira
-- ==========================================

-- ==========================================
-- TABELA: clientes
-- ==========================================

CREATE TABLE clientes (
    id_cliente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    cidade VARCHAR(100),
    ativo BOOLEAN,
    data_cadastro DATE,
    observacoes TEXT
);

-- ==========================================
-- TABELA: produtos
-- ==========================================

CREATE TABLE produtos (
    id_produto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    descricao TEXT
);

-- ==========================================
-- TABELA: status_assinatura
-- ==========================================

CREATE TABLE status_assinatura (
    id_status INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    descricao VARCHAR(30) NOT NULL
);
-- ==========================================
-- TABELA: servidores
-- ==========================================

CREATE TABLE servidores (
    id_servidor INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    fornecedor VARCHAR(100),
    custo_cliente DECIMAL(10,2),
    observacoes TEXT
);
-- ==========================================
-- TABELA: promocoes
-- ==========================================

CREATE TABLE promocoes (
    id_promocao INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    data_inicio DATE,
    data_fim DATE
);
-- ==========================================
-- TABELA: formas_pagamento
-- ==========================================

CREATE TABLE formas_pagamento (
    id_forma_pagamento INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    descricao VARCHAR(50) NOT NULL
);
-- ==========================================
-- TABELA: planos
-- ==========================================

CREATE TABLE planos (
    id_plano INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_produto INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    duracao_dias INTEGER NOT NULL,
    valor DECIMAL(10,2) NOT NULL
);
-- ==========================================
-- TABELA: assinaturas
-- ==========================================

CREATE TABLE assinaturas (
    id_assinatura INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    id_cliente INTEGER NOT NULL,
    id_plano INTEGER NOT NULL,
    id_servidor INTEGER NOT NULL,
    id_status INTEGER NOT NULL,

    data_inicio DATE NOT NULL,
    data_fim DATE NOT NULL,

    usuario VARCHAR(100),
    senha VARCHAR(100),

    observacoes TEXT
);
-- ==========================================
-- TABELA: renovacoes
-- ==========================================

CREATE TABLE renovacoes (
    id_renovacao INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    id_assinatura INTEGER NOT NULL,
    id_promocao INTEGER,

    data_renovacao DATE NOT NULL,
    valor_pago DECIMAL(10,2) NOT NULL,

    observacoes TEXT
);
-- ==========================================
-- TABELA: pagamentos
-- ==========================================

CREATE TABLE pagamentos (
    id_pagamento INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    id_renovacao INTEGER NOT NULL,
    id_forma_pagamento INTEGER NOT NULL,

    valor DECIMAL(10,2) NOT NULL,
    data_pagamento DATE NOT NULL,

    comprovante VARCHAR(255),
    observacoes TEXT
);