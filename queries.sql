-- =============================================
-- Queries SQL Úteis para SmartCanteen
-- Sistema de Gestão de Refeições Universitárias
-- =============================================

-- =========================================
-- 1. CONSULTAS DE UTILIZADORES
-- =========================================

-- 1.1 Listar todos os estudantes com seu saldo
SELECT 
    id,
    nome,
    numero,
    curso,
    email,
    saldo,
    created_at
FROM users
WHERE tipo = 'estudante'
ORDER BY nome;

-- 1.2 Listar todos os funcionários
SELECT 
    id,
    nome,
    numero,
    departamento,
    email,
    created_at
FROM users
WHERE tipo = 'funcionario'
ORDER BY nome;

-- 1.3 Estudantes com saldo abaixo de 10€
SELECT 
    nome,
    numero,
    curso,
    saldo
FROM users
WHERE tipo = 'estudante' AND saldo < 10
ORDER BY saldo ASC;

-- 1.4 Estudantes com maior saldo
SELECT 
    nome,
    numero,
    curso,
    saldo
FROM users
WHERE tipo = 'estudante'
ORDER BY saldo DESC
LIMIT 10;

-- =========================================
-- 2. CONSULTAS DE REFEIÇÕES
-- =========================================

-- 2.1 Listar todas as refeições disponíveis hoje
SELECT 
    id,
    nome,
    categoria,
    preco,
    quantidade_disponivel,
    quantidade_diaria,
    descricao
FROM meals
WHERE quantidade_disponivel > 0
ORDER BY categoria, nome;

-- 2.2 Refeições por categoria
SELECT 
    categoria,
    COUNT(*) as total_refeicoes,
    AVG(preco) as preco_medio,
    SUM(quantidade_diaria) as quantidade_total_diaria
FROM meals
GROUP BY categoria
ORDER BY categoria;

-- 2.3 Refeições mais caras
SELECT 
    nome,
    categoria,
    preco,
    descricao
FROM meals
ORDER BY preco DESC
LIMIT 5;

-- 2.4 Refeições vegetarianas (assumindo que contém 'vegetariano' no nome)
SELECT 
    nome,
    preco,
    quantidade_disponivel,
    descricao
FROM meals
WHERE LOWER(nome) LIKE '%vegetarian%' OR LOWER(descricao) LIKE '%vegetarian%'
ORDER BY nome;

-- 2.5 Refeições com stock baixo (menos de 5 unidades)
SELECT 
    nome,
    categoria,
    preco,
    quantidade_disponivel,
    quantidade_diaria
FROM meals
WHERE quantidade_disponivel < 5
ORDER BY quantidade_disponivel ASC;

-- =========================================
-- 3. CONSULTAS DE CARREGAMENTOS
-- =========================================

-- 3.1 Histórico de carregamentos de um estudante
SELECT 
    r.id,
    r.valor,
    r.data,
    u.nome as estudante,
    u.numero
FROM recharges r
JOIN users u ON r.user_id = u.id
WHERE u.id = 1  -- Substituir pelo ID do estudante
ORDER BY r.data DESC;

-- 3.2 Total carregado por estudante
SELECT 
    u.nome,
    u.numero,
    COUNT(r.id) as num_carregamentos,
    SUM(r.valor) as total_carregado
FROM users u
LEFT JOIN recharges r ON u.id = r.user_id
WHERE u.tipo = 'estudante'
GROUP BY u.id
ORDER BY total_carregado DESC;

-- 3.3 Carregamentos realizados hoje
SELECT 
    r.id,
    u.nome as estudante,
    r.valor,
    r.data
FROM recharges r
JOIN users u ON r.user_id = u.id
WHERE DATE(r.data) = DATE('now')
ORDER BY r.data DESC;

-- 3.4 Carregamentos por mês
SELECT 
    strftime('%Y-%m', r.data) as mes,
    COUNT(r.id) as num_carregamentos,
    SUM(r.valor) as total_carregado
FROM recharges r
GROUP BY mes
ORDER BY mes DESC;

-- =========================================
-- 4. CONSULTAS DE COMPRAS
-- =========================================

-- 4.1 Histórico de compras de um estudante
SELECT 
    p.id,
    m.nome as refeicao,
    m.categoria,
    p.quantidade,
    p.valor_total,
    p.data
FROM purchases p
JOIN meals m ON p.meal_id = m.id
JOIN users u ON p.user_id = u.id
WHERE u.id = 1  -- Substituir pelo ID do estudante
ORDER BY p.data DESC;

-- 4.2 Total gasto por estudante
SELECT 
    u.nome,
    u.numero,
    u.curso,
    COUNT(p.id) as num_compras,
    SUM(p.valor_total) as total_gasto,
    u.saldo as saldo_atual
FROM users u
LEFT JOIN purchases p ON u.id = p.user_id
WHERE u.tipo = 'estudante'
GROUP BY u.id
ORDER BY total_gasto DESC;

-- 4.3 Compras realizadas hoje
SELECT 
    p.id,
    u.nome as estudante,
    m.nome as refeicao,
    p.quantidade,
    p.valor_total,
    p.data
FROM purchases p
JOIN users u ON p.user_id = u.id
JOIN meals m ON p.meal_id = m.id
WHERE DATE(p.data) = DATE('now')
ORDER BY p.data DESC;

-- 4.4 Refeições mais vendidas (Top 10)
SELECT 
    m.nome,
    m.categoria,
    m.preco,
    COUNT(p.id) as total_vendas,
    SUM(p.quantidade) as quantidade_total_vendida,
    SUM(p.valor_total) as receita_total
FROM meals m
JOIN purchases p ON m.id = p.meal_id
GROUP BY m.id
ORDER BY total_vendas DESC
LIMIT 10;

-- 4.5 Vendas por categoria
SELECT 
    m.categoria,
    COUNT(p.id) as total_vendas,
    SUM(p.quantidade) as quantidade_total,
    SUM(p.valor_total) as receita_total,
    AVG(p.valor_total) as ticket_medio
FROM meals m
JOIN purchases p ON m.id = p.meal_id
GROUP BY m.categoria
ORDER BY receita_total DESC;

-- 4.6 Evolução de vendas por dia
SELECT 
    DATE(p.data) as data,
    COUNT(p.id) as total_vendas,
    COUNT(DISTINCT p.user_id) as clientes_unicos,
    SUM(p.valor_total) as receita_total,
    AVG(p.valor_total) as ticket_medio
FROM purchases p
GROUP BY DATE(p.data)
ORDER BY data DESC;

-- =========================================
-- 5. RELATÓRIOS ESTATÍSTICOS
-- =========================================

-- 5.1 Dashboard - Estatísticas Gerais
SELECT 
    (SELECT COUNT(*) FROM users) as total_users,
    (SELECT COUNT(*) FROM users WHERE tipo = 'estudante') as total_estudantes,
    (SELECT COUNT(*) FROM users WHERE tipo = 'funcionario') as total_funcionarios,
    (SELECT COUNT(*) FROM meals) as total_refeicoes,
    (SELECT COUNT(*) FROM purchases WHERE DATE(data) = DATE('now')) as compras_hoje,
    (SELECT COALESCE(SUM(valor_total), 0) FROM purchases WHERE DATE(data) = DATE('now')) as receita_hoje,
    (SELECT SUM(saldo) FROM users WHERE tipo = 'estudante') as saldo_total_estudantes;

-- 5.2 Relatório de Movimentos Diários
SELECT 
    'CARREGAMENTO' as tipo,
    r.id,
    u.nome as utilizador,
    r.valor,
    NULL as refeicao,
    r.data
FROM recharges r
JOIN users u ON r.user_id = u.id
WHERE DATE(r.data) = DATE('now')

UNION ALL

SELECT 
    'COMPRA' as tipo,
    p.id,
    u.nome as utilizador,
    p.valor_total as valor,
    m.nome as refeicao,
    p.data
FROM purchases p
JOIN users u ON p.user_id = u.id
JOIN meals m ON p.meal_id = m.id
WHERE DATE(p.data) = DATE('now')

ORDER BY data DESC;

-- 5.3 Análise de Preferências de Refeições por Curso
SELECT 
    u.curso,
    m.categoria,
    m.nome as refeicao,
    COUNT(p.id) as total_compras
FROM purchases p
JOIN users u ON p.user_id = u.id
JOIN meals m ON p.meal_id = m.id
WHERE u.tipo = 'estudante'
GROUP BY u.curso, m.id
ORDER BY u.curso, total_compras DESC;

-- 5.4 Horários de Pico de Compras
SELECT 
    strftime('%H', data) as hora,
    COUNT(*) as total_compras,
    SUM(valor_total) as receita
FROM purchases
GROUP BY hora
ORDER BY total_compras DESC;

-- 5.5 Análise de Fidelidade de Clientes
SELECT 
    u.nome,
    u.numero,
    u.curso,
    COUNT(p.id) as total_compras,
    SUM(p.valor_total) as total_gasto,
    AVG(p.valor_total) as gasto_medio,
    MIN(p.data) as primeira_compra,
    MAX(p.data) as ultima_compra
FROM users u
JOIN purchases p ON u.id = p.user_id
WHERE u.tipo = 'estudante'
GROUP BY u.id
HAVING COUNT(p.id) > 5
ORDER BY total_compras DESC;

-- 5.6 Receita por Período (Últimos 7 dias)
SELECT 
    DATE(data) as data,
    COUNT(*) as total_vendas,
    SUM(valor_total) as receita,
    AVG(valor_total) as ticket_medio
FROM purchases
WHERE data >= DATE('now', '-7 days')
GROUP BY DATE(data)
ORDER BY data DESC;

-- =========================================
-- 6. CONSULTAS DE GESTÃO E CONTROLO
-- =========================================

-- 6.1 Verificar integridade de saldos (comparar saldo com histórico)
SELECT 
    u.id,
    u.nome,
    u.saldo as saldo_atual,
    COALESCE(SUM(r.valor), 0) as total_carregado,
    COALESCE(SUM(p.valor_total), 0) as total_gasto,
    (COALESCE(SUM(r.valor), 0) - COALESCE(SUM(p.valor_total), 0)) as saldo_esperado,
    (u.saldo - (COALESCE(SUM(r.valor), 0) - COALESCE(SUM(p.valor_total), 0))) as diferenca
FROM users u
LEFT JOIN recharges r ON u.id = r.user_id
LEFT JOIN purchases p ON u.id = p.user_id
WHERE u.tipo = 'estudante'
GROUP BY u.id
HAVING ABS(diferenca) > 0.01;

-- 6.2 Refeições que nunca foram vendidas
SELECT 
    m.id,
    m.nome,
    m.categoria,
    m.preco,
    m.created_at
FROM meals m
LEFT JOIN purchases p ON m.id = p.meal_id
WHERE p.id IS NULL
ORDER BY m.created_at DESC;

-- 6.3 Estudantes que nunca fizeram compras
SELECT 
    u.id,
    u.nome,
    u.numero,
    u.curso,
    u.saldo,
    u.created_at
FROM users u
LEFT JOIN purchases p ON u.id = p.user_id
WHERE u.tipo = 'estudante' AND p.id IS NULL
ORDER BY u.created_at DESC;

-- 6.4 Análise de Stock - Refeições com maior desperdício
SELECT 
    m.nome,
    m.categoria,
    m.quantidade_diaria,
    m.quantidade_disponivel,
    (m.quantidade_diaria - m.quantidade_disponivel) as vendidas,
    ROUND(((m.quantidade_diaria - m.quantidade_disponivel) * 100.0 / m.quantidade_diaria), 2) as taxa_venda
FROM meals
WHERE quantidade_disponivel > 0
ORDER BY taxa_venda ASC;

-- =========================================
-- 7. QUERIES AVANÇADAS COM WINDOW FUNCTIONS
-- =========================================

-- 7.1 Ranking de estudantes por gastos
SELECT 
    nome,
    numero,
    curso,
    total_gasto,
    RANK() OVER (ORDER BY total_gasto DESC) as ranking
FROM (
    SELECT 
        u.nome,
        u.numero,
        u.curso,
        COALESCE(SUM(p.valor_total), 0) as total_gasto
    FROM users u
    LEFT JOIN purchases p ON u.id = p.user_id
    WHERE u.tipo = 'estudante'
    GROUP BY u.id
)
ORDER BY ranking;

-- 7.2 Tendência de vendas por refeição (últimas 7 vendas)
SELECT 
    m.nome,
    p.data,
    p.valor_total,
    AVG(p.valor_total) OVER (
        PARTITION BY m.id 
        ORDER BY p.data 
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) as media_movel_7
FROM purchases p
JOIN meals m ON p.meal_id = m.id
ORDER BY m.nome, p.data DESC;

-- =========================================
-- 8. QUERIES DE MANUTENÇÃO
-- =========================================

-- 8.1 Resetar quantidade disponível de todas as refeições (para novo dia)
UPDATE meals
SET quantidade_disponivel = quantidade_diaria;

-- 8.2 Remover compras antigas (mais de 1 ano)
DELETE FROM purchases
WHERE data < DATE('now', '-1 year');

-- 8.3 Remover carregamentos antigos (mais de 1 ano)
DELETE FROM recharges
WHERE data < DATE('now', '-1 year');
