-- Garante que estamos usando o banco de dados certo
USE vendas_lab2_db;

-- Escolhe o nome do cliente e soma todas as quantidades que ele pediu
SELECT 
    clientes.nome_cliente,
    SUM(pedidos.quantidade) AS quantidade_total
-- Começa buscando os dados na tabela de pedidos
FROM pedidos
-- Junta com a tabela de clientes onde o código do cliente for igual nas duas
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
-- Agrupa tudo por cliente para que a soma seja feita individualmente para cada um
GROUP BY clientes.id_cliente, clientes.nome_cliente
-- Ordena da maior quantidade para a menor (DESC); em caso de empate, ordem alfabética do nome
ORDER BY quantidade_total DESC, clientes.nome_cliente;