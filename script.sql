
USE gestao_pedidos;

-- 1. Junte os pedidos com seus respectivos produtos

SELECT pedido.*, produto.nome AS nome_produto
FROM pedido
JOIN produto ON pedido.id_produto = produto.id;

-- 2. Junte os clientes com seus respectivos pedidos

SELECT cliente.nome, pedido.*
FROM cliente
JOIN pedido ON cliente.id = pedido.id_cliente;

-- 3. Mostre somente os pedidos junto com o cliente número 1

SELECT cliente.nome, pedido.*
FROM cliente
JOIN pedido ON cliente.id = pedido.id_cliente
WHERE cliente.id = 1;

-- 4. Mostre somente os últimos 2 pedidos e seus respectivos produtos

SELECT pedido.*, produto.nome AS nome_produto
FROM pedido
JOIN produto ON pedido.id_produto = produto.id
ORDER BY pedido.id DESC
LIMIT 2;
