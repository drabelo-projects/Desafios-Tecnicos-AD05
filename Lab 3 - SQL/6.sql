-- Tarefa 6. Agrupe os pedidos pelo nome do produto, converta os nomes dos produtos para minúsculas e 
-- mostre a quantidade total pedida para cada produto, ordenando pelo nome do produto.

SELECT
    LOWER(pr.nome_produto) AS nome_produto_minusculo,
    SUM(p.quantidade) AS quantidade_total_pedida
FROM pedidos p
INNER JOIN produtos pr ON pr.id_produto = p.id_produto
GROUP BY pr.nome_produto
ORDER BY nome_produto_minusculo ASC;