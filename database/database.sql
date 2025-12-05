-- Criar o banco de dados
CREATE DATABASE ecommerce;
USE ecommerce;

-- ============================
-- TABELA: CLIENTES
-- ============================
CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    cidade VARCHAR(100)
);

-- ============================
-- TABELA: PRODUTOS
-- ============================
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);

-- ============================
-- TABELA: PEDIDOS
-- ============================
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    data_pedido DATE NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- ============================
-- TABELA: ITENS DO PEDIDO
-- ============================
CREATE TABLE itens_pedido (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- ============================
-- INSERIR DADOS DE EXEMPLO
-- ============================
INSERT INTO clientes (nome, email, cidade)
VALUES
    ("João Silva", "joao@email.com", "São Paulo"),
    ("Maria Souza", "maria@email.com", "Belo Horizonte"),
    ("Carlos Lima", "carlos@email.com", "Rio de Janeiro");

INSERT INTO produtos (nome, preco)
VALUES
    ("Teclado", 120.00),
    ("Mouse", 80.00),
    ("Monitor", 900.00),
    ("Cadeira Gamer", 1500.00);

INSERT INTO pedidos (cliente_id, data_pedido)
VALUES
    (1, "2025-01-05"),
    (2, "2025-01-07"),
    (3, "2025-01-09");

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade)
VALUES
    (1, 1, 2),  -- João comprou 2 teclados
    (1, 2, 1),  -- João comprou 1 mouse
    (2, 4, 1),  -- Maria comprou 1 cadeira gamer
    (3, 3, 1),  -- Carlos comprou 1 monitor
    (3, 2, 3);  -- Carlos comprou 3 mouses

-- ============================
-- CONSULTAS PROFISSIONAIS
-- ============================

-- Listar todos os clientes
SELECT * FROM clientes;

-- Listar produtos e preços
SELECT * FROM produtos;

-- Pedidos com nome do cliente
SELECT pedidos.id, clientes.nome, pedidos.data_pedido
FROM pedidos
JOIN clientes ON pedidos.cliente_id = clientes.id;

-- Faturamento por produto
SELECT produtos.nome, SUM(produtos.preco * itens_pedido.quantidade) AS faturamento
FROM itens_pedido
JOIN produtos ON itens_pedido.produto_id = produtos.id
GROUP BY produtos.nome
ORDER BY faturamento DESC;

-- Produtos mais vendidos (em quantidade)
SELECT produtos.nome, SUM(itens_pedido.quantidade) AS total_vendido
FROM itens_pedido
JOIN produtos ON produtos.id = itens_pedido.produto_id
GROUP BY produtos.nome
ORDER BY total_vendido DESC;

-- Clientes que mais gastaram
SELECT clientes.nome, SUM(produtos.preco * itens_pedido.quantidade) AS total_gasto
FROM clientes
JOIN pedidos ON pedidos.cliente_id = clientes.id
JOIN itens_pedido ON itens_pedido.pedido_id = pedidos.id
JOIN produtos ON produtos.id = itens_pedido.produto_id
GROUP BY clientes.nome
ORDER BY total_gasto DESC;

-- Detalhamento completo do pedido
SELECT pedidos.id AS pedido_id,
       clientes.nome AS cliente,
       produtos.nome AS produto,
       itens_pedido.quantidade,
       produtos.preco,
       (produtos.preco * itens_pedido.quantidade) AS total_item
FROM itens_pedido
JOIN pedidos ON itens_pedido.pedido_id = pedidos.id
JOIN produtos ON itens_pedido.produto_id = produtos.id
JOIN clientes ON pedidos.cliente_id = clientes.i_
