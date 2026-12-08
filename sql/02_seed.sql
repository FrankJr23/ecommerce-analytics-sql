-- 2. INSERÇÃO DE CLIENTES
INSERT INTO clientes (nome, cidade, estado, data_cadastro) VALUES
('Ana Paula Silva', 'Curitiba', 'PR', '2025-01-10'),
('Bruno Costa', 'São Paulo', 'SP', '2025-01-15'),
('Carla Mendes', 'Manaus', 'AM', '2025-02-03'),
('Diego Oliveira', 'Belo Horizonte', 'MG', '2025-02-18'),
('Eduarda Rocha', 'Curitiba', 'PR', '2025-03-01'),
('Felipe Santos', 'Rio de Janeiro', 'RJ', '2025-03-12'),
('Gabriela Lima', 'Florianópolis', 'SC', '2025-03-25'),
('Henrique Alves', 'São Paulo', 'SP', '2025-04-05'),
('Isabela Ferreira', 'Salvador', 'BA', '2025-04-19'),
('João Pedro Souza', 'Porto Alegre', 'RS', '2025-05-02');

-- 3. INSERÇÃO DE PRODUTOS
INSERT INTO produtos (nome, categoria, preco_custo, preco_venda) VALUES
('Teclado Mecânico RGB', 'Periféricos', 180.00, 349.90),
('Mouse Sem Fio Ergonômico', 'Periféricos', 65.00, 149.90),
('Monitor 27" IPS', 'Monitores', 720.00, 1199.00),
('Suporte Articulado de Monitor', 'Acessórios', 85.00, 189.90),
('Headset Bluetooth', 'Áudio', 140.00, 299.90),
('Cadeira Ergonômica Mesh', 'Mobiliário', 550.00, 999.00),
('Webcam Full HD', 'Periféricos', 110.00, 239.90),
('Hub USB-C 7 em 1', 'Acessórios', 75.00, 169.90);

-- 4. INSERÇÃO DE PEDIDOS (com entregas no prazo, atrasadas e cancelamentos)
INSERT INTO pedidos (id_cliente, data_pedido, data_entrega_prevista, data_entrega_real, status) VALUES
(1, '2025-05-05', '2025-05-10', '2025-05-09', 'Entregue'),   -- No prazo
(2, '2025-05-07', '2025-05-12', '2025-05-15', 'Entregue'),   -- Atrasado (3 dias)
(3, '2025-05-10', '2025-05-18', '2025-05-22', 'Entregue'),   -- Atrasado (4 dias)
(4, '2025-05-12', '2025-05-17', NULL,         'Cancelado'),  -- Cancelado
(1, '2025-05-15', '2025-05-20', '2025-05-19', 'Entregue'),   -- Recorrente, no prazo
(5, '2025-05-18', '2025-05-23', '2025-05-23', 'Entregue'),   -- No prazo
(6, '2025-05-20', '2025-05-26', '2025-05-29', 'Entregue'),   -- Atrasado (3 dias)
(2, '2025-05-25', '2025-05-30', '2025-05-29', 'Entregue'),   -- Recorrente, no prazo
(7, '2025-06-02', '2025-06-07', '2025-06-06', 'Entregue'),   -- No prazo
(8, '2025-06-05', '2025-06-10', NULL,         'Cancelado'),  -- Cancelado
(9, '2025-06-08', '2025-06-15', '2025-06-19', 'Entregue'),   -- Atrasado (4 dias)
(10,'2025-06-10', '2025-06-16', '2025-06-15', 'Entregue'),   -- No prazo
(3, '2025-06-14', '2025-06-22', '2025-06-21', 'Entregue'),   -- Recorrente, no prazo
(1, '2025-06-18', '2025-06-23', '2025-06-22', 'Entregue'),   -- Recorrente (3ª compra)
(5, '2025-06-22', '2025-06-28', NULL,         'Em Trânsito');-- Em trânsito

-- 5. INSERÇÃO DE ITENS DOS PEDIDOS
INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, desconto) VALUES
(1, 1, 1, 0.00),
(1, 2, 1, 5.00),
(2, 3, 1, 10.00),
(2, 4, 1, 0.00),
(3, 6, 1, 5.00),
(4, 5, 2, 0.00),
(5, 7, 1, 0.00),
(5, 8, 2, 10.00),
(6, 1, 1, 0.00),
(6, 5, 1, 5.00),
(7, 3, 2, 15.00),
(8, 2, 2, 0.00),
(9, 6, 1, 0.00),
(9, 4, 1, 5.00),
(10, 7, 1, 0.00),
(11, 5, 1, 10.00),
(11, 8, 1, 0.00),
(12, 3, 1, 5.00),
(13, 1, 1, 0.00),
(13, 2, 1, 0.00),
(14, 6, 1, 10.00),
(15, 7, 1, 0.00);