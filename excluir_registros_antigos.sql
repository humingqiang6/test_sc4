-- Consulta para excluir registros antigos (mais de 1 ano)
DELETE FROM tabela_exemplo
WHERE data_criacao < DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Consulta alternativa para excluir registros antigos (SQL Server)
-- DELETE FROM tabela_exemplo
-- WHERE data_criacao < DATEADD(year, -1, GETDATE());

-- Consulta alternativa para excluir registros antigos (PostgreSQL)
-- DELETE FROM tabela_exemplo
-- WHERE data_criacao < CURRENT_DATE - INTERVAL '1 year';
