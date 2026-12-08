-- ============================================================================
-- 03_views.sql — Camada Analítica para Dashboard (Power BI / Looker Studio)
-- ============================================================================

-- 1. VIEW FATO DE VENDAS (Base principal para fatiar por data, estado e categoria no BI)
CREATE OR REPLACE VIEW vw_vendas_detalhadas AS
SELECT
    p.id AS id_pedido,
    p.data_pedido,
    p.status,
    c.id AS id_cliente,
    c.nome AS cliente,
    c.cidade,
    c.estado,
    pr.id AS id_produto,
    pr.nome AS produto,
    pr.categoria,
    ip.quantidade,
    pr.preco_custo,
    pr.preco_venda,
    ip.desconto AS desconto_pct,
    ROUND(ip.quantidade * pr.preco_venda, 2) AS faturamento_bruto,
    ROUND((ip.quantidade * pr.preco_venda) * (ip.desconto / 100.0), 2) AS valor_desconto,
    ROUND((ip.quantidade * pr.preco_venda) * (1 - ip.desconto / 100.0), 2) AS faturamento_liquido,
    ROUND(ip.quantidade * pr.preco_custo, 2) AS custo_total,
    ROUND(
        ((ip.quantidade * pr.preco_venda) * (1 - ip.desconto / 100.0)) - (ip.quantidade * pr.preco_custo),
        2
    ) AS lucro_liquido
FROM itens_pedido ip
INNER JOIN pedidos p ON ip.id_pedido = p.id
INNER JOIN produtos pr ON ip.id_produto = pr.id
INNER JOIN clientes c ON p.id_cliente = c.id;


-- 2. PERFORMANCE FINANCEIRA POR CATEGORIA (Desconsiderando pedidos cancelados)
CREATE OR REPLACE VIEW vw_performance_categoria AS
SELECT
    categoria,
    COUNT(DISTINCT id_pedido) AS total_pedidos,
    SUM(quantidade) AS unidades_vendidas,
    SUM(faturamento_bruto) AS faturamento_bruto,
    SUM(faturamento_liquido) AS faturamento_liquido,
    SUM(custo_total) AS custo_total,
    SUM(lucro_liquido) AS lucro_liquido,
    ROUND(
        (SUM(lucro_liquido) / NULLIF(SUM(faturamento_liquido), 0)) * 100,
        2
    ) AS margem_lucro_pct
FROM vw_vendas_detalhadas
WHERE status <> 'Cancelado'
GROUP BY categoria
ORDER BY faturamento_liquido DESC;


-- 3. LOGÍSTICA E ATRASO NAS ENTREGAS
CREATE OR REPLACE VIEW vw_logistica_entregas AS
SELECT
    p.id AS id_pedido,
    c.cidade,
    c.estado,
    p.data_pedido,
    p.data_entrega_prevista,
    p.data_entrega_real,
    p.status,
    CASE
        WHEN p.status = 'Entregue' THEN (p.data_entrega_real - p.data_entrega_prevista)
        ELSE NULL
    END AS dias_diferenca, -- Positivo = atraso | Zero ou negativo = no prazo/adiantado
    CASE
        WHEN p.status = 'Entregue' AND p.data_entrega_real > p.data_entrega_prevista THEN 'Atrasado'
        WHEN p.status = 'Entregue' AND p.data_entrega_real <= p.data_entrega_prevista THEN 'No Prazo'
        ELSE p.status
    END AS status_entrega
FROM pedidos p
INNER JOIN clientes c ON p.id_cliente = c.id;


-- 4. RECORRÊNCIA E TICKET MÉDIO POR CLIENTE (Apenas pedidos válidos)
CREATE OR REPLACE VIEW vw_recorrencia_clientes AS
WITH resumo_pedidos AS (
    SELECT
        id_cliente,
        id_pedido,
        data_pedido,
        SUM(faturamento_liquido) AS valor_pedido
    FROM vw_vendas_detalhadas
    WHERE status <> 'Cancelado'
    GROUP BY id_cliente, id_pedido, data_pedido
)
SELECT
    c.id AS id_cliente,
    c.nome AS cliente,
    c.cidade,
    c.estado,
    COUNT(rp.id_pedido) AS total_pedidos,
    MIN(rp.data_pedido) AS primeira_compra,
    MAX(rp.data_pedido) AS ultima_compra,
    COALESCE(SUM(rp.valor_pedido), 0) AS total_gasto_liquido,
    COALESCE(ROUND(AVG(rp.valor_pedido), 2), 0) AS ticket_medio,
    CASE
        WHEN COUNT(rp.id_pedido) >= 2 THEN 'Recorrente'
        WHEN COUNT(rp.id_pedido) = 1 THEN 'Compra Única'
        ELSE 'Sem Compras Válidas'
    END AS perfil_cliente
FROM clientes c
LEFT JOIN resumo_pedidos rp ON c.id = rp.id_cliente
GROUP BY c.id, c.nome, c.cidade, c.estado
ORDER BY total_gasto_liquido DESC;