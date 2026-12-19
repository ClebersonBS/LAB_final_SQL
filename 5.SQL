-- Garante que estamos usando o banco de dados certo
USE vendas_lab2_db;

-- Escolhe o código do pedido, pega só as 3 primeiras letras do nome do cliente, o nome do produto e o valor total
SELECT 
    pedidos.id_pedido,
    SUBSTRING(clientes.nome_cliente, 1, 3) AS nome_cliente_abreviado,
    produtos.nome_produto,
    pedidos.total
-- Começa buscando os dados na tabela de pedidos
FROM pedidos
-- Junta com a tabela de clientes onde o código do cliente for igual nas duas
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
-- Junta também com a tabela de produtos onde o código do produto for igual nas duas
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
-- Ordena pelo nome do produto e depois pelo número do pedido
ORDER BY produtos.nome_produto, pedidos.id_pedido;