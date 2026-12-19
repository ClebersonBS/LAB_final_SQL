# LAB Final de SQL — Avaliação de Conclusão de Módulo (SQL-12)

Repositório com a resolução da avaliação final do módulo de **SQL** do bootcamp de **Análise de Dados** da Generation Brasil.

O objetivo da atividade é analisar um conjunto de dados de vendas (`vendas_lab2_db`, criado no Lab 02) utilizando **MySQL** para responder perguntas de negócio sobre pedidos, clientes e produtos.

## 🗂️ Estrutura do Repositório

Cada arquivo contém a consulta SQL comentada correspondente a uma tarefa da avaliação:

| Arquivo | Descrição da Tarefa | Principais comandos utilizados |
| :--- | :--- | :--- |
| `1.SQL` | Listar pedidos de produtos que custam mais de R$ 25,00 | `SELECT`, `INNER JOIN`, `WHERE`, `ORDER BY` |
| `2.SQL` | Listar clientes e a quantidade total de produtos solicitados | `INNER JOIN`, `SUM()`, `GROUP BY`, `ORDER BY DESC` |
| `3.SQL` | Calcular o total de vendas por produto e classificar a receita | `INNER JOIN`, `SUM()`, `CASE WHEN`, `GROUP BY` |
| `4.SQL` | Identificar clientes com 2 ou mais pedidos acima de R$ 100 em dez/2023 | `INNER JOIN`, `WHERE`, `BETWEEN`, `COUNT()`, `HAVING` |
| `5.SQL` | Exibir pedidos com as 3 primeiras letras do nome do cliente e o produto | `INNER JOIN` (3 tabelas), `SUBSTRING()`, `ORDER BY` |
| `6.SQL` | Somar a quantidade pedida por produto com o nome em minúsculas | `INNER JOIN`, `LOWER()`, `SUM()`, `GROUP BY` |

## 🛠️ Tecnologias Utilizadas

* **MySQL 8.0**
* **MySQL Workbench**

## 🚀 Como Executar

1. Certifique-se de que o banco de dados **`vendas_lab2_db`** (com as tabelas `produtos`, `clientes` e `pedidos`) já foi criado no seu servidor MySQL.
2. Abra qualquer um dos arquivos (`1.SQL` a `6.SQL`) no **MySQL Workbench**.
3. Execute a consulta (todos os arquivos já incluem `USE vendas_lab2_db;` no início).

---
Desenvolvido por **Cleberson Barbosa dos Santos**
