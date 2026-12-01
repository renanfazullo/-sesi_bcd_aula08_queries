USE gestao_pedidos;

-- 1. Listando produtos
-- Liste todos os produtos mostrando apenas id e nome
-- Ordene pelo nome em ordem alfabetica

SELECT id, nome
FROM produto
ORDER BY nome ASC;


-- 2. Produtos mais recentes
-- Mostre os 5 ultimos produtos cadastrados

SELECT *
FROM produto
ORDER BY id DESC
LIMIT 5;


-- 3. Maiores pedidos
-- Liste id, quantidade e valor_unitario
-- Do maior valor unitario para o menor

SELECT id, quantidade, valor_unitario
FROM pedido
ORDER BY valor_unitario DESC;


-- 4. Primeiros pedidos
-- Mostre os 10 ultimos pedidos cadastrados

SELECT *
FROM pedido
ORDER BY id DESC
LIMIT 10;


-- 5. Pedidos com nomes dos clientes
-- Mostre id, nome do cliente, quantidade e valor_unitario

SELECT pedido.id, cliente.nome, pedido.quantidade, pedido.valor_unitario
FROM pedido
JOIN cliente ON pedido.id_cliente = cliente.id;


-- 6. Pedidos com nome do produto
-- Mostre id, nome do produto, quantidade e valor_unitario

SELECT pedido.id, produto.nome, pedido.quantidade, pedido.valor_unitario
FROM pedido
JOIN produto ON pedido.id_produto = produto.id;


-- 7. Pedidos completos
-- Mostre id, cliente, produto, quantidade, valor_unitario e subtotal

SELECT pedido.id, cliente.nome AS nome_cliente,
       produto.nome AS nome_produto,
       pedido.quantidade, pedido.valor_unitario,
       pedido.subtotal
FROM pedido
JOIN cliente ON pedido.id_cliente = cliente.id
JOIN produto ON pedido.id_produto = produto.id;


-- 8. Os 5 pedidos de maior valor
-- Mostre cliente, produto e subtotal

SELECT cliente.nome AS nome_cliente,
       produto.nome AS nome_produto,
       pedido.subtotal
FROM pedido
JOIN cliente ON pedido.id_cliente = cliente.id
JOIN produto ON pedido.id_produto = produto.id
ORDER BY pedido.subtotal DESC
LIMIT 5;


-- 9. Quantidade de clientes
-- Conte quantos clientes estao cadastrados

SELECT COUNT(*) AS quantidade_clientes
FROM cliente;


-- 10. Quantidade de produtos
-- Conte quantos produtos estao cadastrados

SELECT COUNT(*) AS quantidade_produtos
FROM produto;


-- 11. Quantidade de pedidos por cliente
-- Mostre o nome dos clientes e a quantidade de pedidos

SELECT cliente.nome, COUNT(pedido.id) AS quantidade_pedidos
FROM cliente
LEFT JOIN pedido ON cliente.id = pedido.id_cliente
GROUP BY cliente.id, cliente.nome;


-- 12. Quantidade de pedidos por produto
-- Mostre o nome dos produtos e quantas vezes aparecem
-- Ordene pelo nome do produto

SELECT produto.nome, COUNT(pedido.id) AS quantidade_pedidos
FROM produto
LEFT JOIN pedido ON produto.id = pedido.id_produto
GROUP BY produto.id, produto.nome
ORDER BY produto.nome ASC;


-- 13. Valor total dos pedidos
-- Calcule o valor total utilizando subtotal

SELECT SUM(subtotal) AS valor_total_pedidos
FROM pedido;


-- 14. Quantidade media por pedido
-- Calcule a media de produtos por pedido

SELECT AVG(quantidade) AS media_quantidade_por_pedido
FROM pedido;


-- 15. Total vendido por produto
-- Mostre o nome e o total vendido de cada produto
-- Ordene do maior valor vendido para o menor

SELECT produto.nome, SUM(pedido.subtotal) AS total_vendido
FROM produto
JOIN pedido ON produto.id = pedido.id_produto
GROUP BY produto.id, produto.nome
ORDER BY total_vendido DESC;