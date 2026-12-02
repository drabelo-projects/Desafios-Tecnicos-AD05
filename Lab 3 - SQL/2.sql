-- Tarefa 2. Liste cada cliente e a quantidade total de produtos solicitados, ordenados pela maior quantidade total.
SELECT
    c.nome_cliente,
    SUM(p.quantidade) AS quantidade_total
FROM pedidos p
INNER JOIN clientes c ON c.id_cliente = p.id_cliente
GROUP BY c.nome_cliente
ORDER BY quantidade_total DESC;