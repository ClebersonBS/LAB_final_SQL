-- Garante que estamos usando o banco de dados certo
USE vendas_lab2_db;

-- Escolhe quais colunas vão aparecer na tabela de resultado
SELECT 
    pedidos.id_pedido,
    pedidos.id_produto,
    pedidos.quantidade,
    pedidos.total
-- Começa buscando os dados na tabela de pedidos
FROM pedidos
-- Junta com a tabela de produtos onde o código do produto for igual nas duas
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
-- Filtra para mostrar só os pedidos de produtos que custam mais de 25 reais
WHERE produtos.preco > 25
-- Ordena o resultado pelo produto e depois pelo número do pedido
ORDER BY pedidos.id_produto, pedidos.id_pedido;