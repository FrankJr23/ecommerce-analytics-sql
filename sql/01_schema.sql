-- 1. CRIAÇÃO DAS TABELAS
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(80) NOT NULL,
    estado CHAR(2) NOT NULL,
    data_cadastro DATE NOT NULL
);

CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco_custo NUMERIC(10, 2) NOT NULL,
    preco_venda NUMERIC(10, 2) NOT NULL
);

CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL REFERENCES clientes(id),
    data_pedido DATE NOT NULL,
    data_entrega_prevista DATE NOT NULL,
    data_entrega_real DATE, -- NULL quando cancelado ou em trânsito
    status VARCHAR(20) NOT NULL CHECK (status IN ('Entregue', 'Cancelado', 'Em Trânsito'))
);

CREATE TABLE itens_pedido (
    id SERIAL PRIMARY KEY,
    id_pedido INT NOT NULL REFERENCES pedidos(id),
    id_produto INT NOT NULL REFERENCES produtos(id),
    quantidade INT NOT NULL CHECK (quantidade > 0),
    desconto NUMERIC(5, 2) DEFAULT 0.00 -- Percentual (ex: 10.00 = 10%)
);