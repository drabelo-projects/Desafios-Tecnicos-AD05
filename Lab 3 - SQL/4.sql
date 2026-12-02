-- Tarefa 4. Encontre clientes que fizeram pelo menos dois pedidos em dezembro de 2023, com cada pedido totalizando mais de R$ 100. 
-- Exiba seus nomes e o número de pedidos qualificados.
SELECT
    c.nome_cliente,
    COUNT(p.id_pedido) AS total_pedidos
FROM pedidos p
INNER JOIN clientes c ON c.id_cliente = p.id_cliente
WHERE p.data_pedido >= '2023-12-01'
  AND p.data_pedido < '2024-01-01'
  AND p.total > 100
GROUP BY c.id_cliente, c.nome_cliente
HAVING COUNT(p.id_pedido) >= 2;