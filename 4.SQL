-- Garante que estamos usando o banco de dados certo
USE vendas_lab2_db;

-- Escolhe o nome do cliente e conta quantos pedidos ele fez
SELECT 
    clientes.nome_cliente,
    COUNT(pedidos.id_pedido) AS total_pedidos
-- Começa buscando os dados na tabela de pedidos
FROM pedidos
-- Junta com a tabela de clientes onde o código do cliente for igual nas duas
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
-- Filtra antes de contar: só pedidos de dezembro/2023 e com valor acima de 100 reais
WHERE pedidos.data_pedido BETWEEN '2023-12-01' AND '2023-12-31'
  AND pedidos.total > 100
-- Agrupa os pedidos por cliente para contar individualmente
GROUP BY clientes.id_cliente, clientes.nome_cliente
-- Filtra depois da contagem: mantém só quem tem 2 ou mais pedidos qualificados
HAVING COUNT(pedidos.id_pedido) >= 2
-- Ordena o resultado pelo código do cliente
ORDER BY clientes.id_cliente;