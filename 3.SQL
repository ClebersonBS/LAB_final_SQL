-- Garante que estamos usando o banco de dados certo
USE vendas_lab2_db;

-- Escolhe o nome do produto, soma o valor total das vendas e cria uma coluna de classificação
SELECT 
    produtos.nome_produto,
    SUM(pedidos.total) AS total_vendas,
    -- Verifica a soma das vendas para classificar a receita
    CASE
        -- Se o total de vendas passar de 300, escreve 'Receita Alta'
        WHEN SUM(pedidos.total) > 300 THEN 'Receita Alta'
        -- Caso contrário, escreve 'Receita Baixa'
        ELSE 'Receita Baixa'
    -- Termina a condição CASE e dá o nome de 'categoria_receita' para a coluna
    END AS categoria_receita
-- Começa buscando os dados na tabela de pedidos
FROM pedidos
-- Junta com a tabela de produtos onde o código do produto for igual nas duas
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
-- Agrupa tudo por produto para fazer a soma de cada um separadamente
GROUP BY produtos.id_produto, produtos.nome_produto
-- Ordena o resultado pelo nome do produto em ordem alfabética
ORDER BY produtos.nome_produto;