-- =============================================
-- SmartCanteen Database Schema
-- Sistema de Gestão de Refeições Universitárias
-- =============================================

-- Criar tabela de utilizadores
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    numero TEXT UNIQUE NOT NULL,
    tipo TEXT NOT NULL CHECK(tipo IN ('estudante', 'funcionario')),
    curso TEXT,
    departamento TEXT,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    saldo REAL DEFAULT 0.0 CHECK(saldo >= 0),
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Criar tabela de refeições
CREATE TABLE IF NOT EXISTS meals (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    categoria TEXT NOT NULL,
    preco REAL NOT NULL CHECK(preco > 0),
    quantidade_diaria INTEGER NOT NULL CHECK(quantidade_diaria >= 0),
    quantidade_disponivel INTEGER NOT NULL CHECK(quantidade_disponivel >= 0),
    descricao TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- Criar tabela de carregamentos
CREATE TABLE IF NOT EXISTS recharges (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    valor REAL NOT NULL CHECK(valor > 0),
    data TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);

-- Criar tabela de compras
CREATE TABLE IF NOT EXISTS purchases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    meal_id INTEGER NOT NULL,
    quantidade INTEGER NOT NULL CHECK(quantidade > 0),
    valor_total REAL NOT NULL CHECK(valor_total > 0),
    data TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    FOREIGN KEY (meal_id) REFERENCES meals (id) ON DELETE CASCADE
);

-- Criar índices para melhor performance
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_numero ON users(numero);
CREATE INDEX IF NOT EXISTS idx_users_tipo ON users(tipo);
CREATE INDEX IF NOT EXISTS idx_meals_categoria ON meals(categoria);
CREATE INDEX IF NOT EXISTS idx_recharges_user_id ON recharges(user_id);
CREATE INDEX IF NOT EXISTS idx_recharges_data ON recharges(data);
CREATE INDEX IF NOT EXISTS idx_purchases_user_id ON purchases(user_id);
CREATE INDEX IF NOT EXISTS idx_purchases_meal_id ON purchases(meal_id);
CREATE INDEX IF NOT EXISTS idx_purchases_data ON purchases(data);

-- Triggers para validações adicionais
-- Trigger para garantir que apenas estudantes têm saldo
CREATE TRIGGER IF NOT EXISTS validate_user_saldo_insert
BEFORE INSERT ON users
FOR EACH ROW
WHEN NEW.tipo = 'funcionario' AND NEW.saldo != 0
BEGIN
    SELECT RAISE(ABORT, 'Funcionários não podem ter saldo inicial');
END;

-- Trigger para garantir que curso é obrigatório para estudantes
CREATE TRIGGER IF NOT EXISTS validate_student_curso_insert
BEFORE INSERT ON users
FOR EACH ROW
WHEN NEW.tipo = 'estudante' AND NEW.curso IS NULL
BEGIN
    SELECT RAISE(ABORT, 'Estudantes devem ter um curso definido');
END;

-- Trigger para garantir que departamento é obrigatório para funcionários
CREATE TRIGGER IF NOT EXISTS validate_employee_department_insert
BEFORE INSERT ON users
FOR EACH ROW
WHEN NEW.tipo = 'funcionario' AND NEW.departamento IS NULL
BEGIN
    SELECT RAISE(ABORT, 'Funcionários devem ter um departamento definido');
END;

-- Views úteis para relatórios
-- View: Resumo de utilizadores por tipo
CREATE VIEW IF NOT EXISTS view_users_summary AS
SELECT 
    tipo,
    COUNT(*) as total,
    SUM(CASE WHEN tipo = 'estudante' THEN saldo ELSE 0 END) as saldo_total
FROM users
GROUP BY tipo;

-- View: Estatísticas de refeições
CREATE VIEW IF NOT EXISTS view_meals_stats AS
SELECT 
    m.id,
    m.nome,
    m.categoria,
    m.preco,
    m.quantidade_diaria,
    m.quantidade_disponivel,
    COUNT(p.id) as total_vendas,
    COALESCE(SUM(p.quantidade), 0) as quantidade_vendida,
    COALESCE(SUM(p.valor_total), 0) as receita_total
FROM meals m
LEFT JOIN purchases p ON m.id = p.meal_id
GROUP BY m.id;

-- View: Histórico completo de transações
CREATE VIEW IF NOT EXISTS view_transactions AS
SELECT 
    'CARREGAMENTO' as tipo,
    r.id,
    r.user_id,
    u.nome as user_nome,
    r.valor,
    NULL as meal_id,
    NULL as meal_nome,
    r.data
FROM recharges r
JOIN users u ON r.user_id = u.id
UNION ALL
SELECT 
    'COMPRA' as tipo,
    p.id,
    p.user_id,
    u.nome as user_nome,
    p.valor_total as valor,
    p.meal_id,
    m.nome as meal_nome,
    p.data
FROM purchases p
JOIN users u ON p.user_id = u.id
JOIN meals m ON p.meal_id = m.id
ORDER BY data DESC;

-- View: Top 10 refeições mais vendidas
CREATE VIEW IF NOT EXISTS view_top_meals AS
SELECT 
    m.nome,
    m.categoria,
    m.preco,
    COUNT(p.id) as total_vendas,
    SUM(p.quantidade) as quantidade_total,
    SUM(p.valor_total) as receita_total
FROM meals m
JOIN purchases p ON m.id = p.meal_id
GROUP BY m.id
ORDER BY total_vendas DESC
LIMIT 10;

-- View: Vendas por categoria
CREATE VIEW IF NOT EXISTS view_sales_by_category AS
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

-- View: Resumo diário de vendas
CREATE VIEW IF NOT EXISTS view_daily_sales AS
SELECT 
    DATE(p.data) as data,
    COUNT(DISTINCT p.user_id) as clientes_unicos,
    COUNT(p.id) as total_transacoes,
    SUM(p.quantidade) as quantidade_total,
    SUM(p.valor_total) as receita_total,
    AVG(p.valor_total) as ticket_medio
FROM purchases p
GROUP BY DATE(p.data)
ORDER BY data DESC;
