-- Tarefa 5. Liste cada pedido com os três primeiros caracteres do nome do cliente, o nome do produto e o valor total do pedido.

SELECT
    p.id_pedido,
    LEFT(c.nome_cliente, 3) AS nome_cliente_abreviado,
    pr.nome_produto,
    p.total
FROM pedidos p
INNER JOIN clientes c ON c.id_cliente = p.id_cliente
INNER JOIN produtos pr ON pr.id_produto = p.id_produto
ORDER BY pr.nome_produto, p.id_pedido;
