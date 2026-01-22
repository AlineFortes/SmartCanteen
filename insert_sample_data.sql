-- =============================================
-- Dados de Exemplo para SmartCanteen
-- Sistema de Gestão de Refeições Universitárias
-- =============================================

-- IMPORTANTE: As passwords são 'password123' para todos os utilizadores
-- Hash gerado com bcrypt

-- Inserir Estudantes
INSERT INTO users (nome, numero, tipo, curso, email, password_hash, saldo) VALUES
('João Silva', '20230001', 'estudante', 'Engenharia Informática', 'joao@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 50.00),
('Maria Santos', '20230002', 'estudante', 'Gestão', 'maria@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 30.00),
('Pedro Costa', '20230003', 'estudante', 'Engenharia Civil', 'pedro@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 25.00),
('Rita Ferreira', '20230004', 'estudante', 'Arquitetura', 'rita@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 40.00),
('Tiago Sousa', '20230005', 'estudante', 'Medicina', 'tiago@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 60.00),
('Sofia Alves', '20230006', 'estudante', 'Direito', 'sofia@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 35.00),
('Miguel Rocha', '20230007', 'estudante', 'Economia', 'miguel@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 45.00),
('Ana Pereira', '20230008', 'estudante', 'Psicologia', 'anap@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 55.00);

-- Inserir Funcionários
INSERT INTO users (nome, numero, tipo, departamento, email, password_hash, saldo) VALUES
('Ana Oliveira', 'F001', 'funcionario', 'Cantina', 'ana@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 0.00),
('Carlos Ferreira', 'F002', 'funcionario', 'Administração', 'carlos@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 0.00),
('Paula Martins', 'F003', 'funcionario', 'Gestão Financeira', 'paula@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5eDhW.aP7yCEu', 0.00);

-- Inserir Refeições - Pratos Principais
INSERT INTO meals (nome, categoria, preco, quantidade_diaria, quantidade_disponivel, descricao) VALUES
('Frango Assado com Arroz', 'Prato Principal', 5.50, 30, 30, 'Frango assado no forno acompanhado de arroz branco e salada fresca'),
('Bacalhau à Brás', 'Prato Principal', 6.00, 25, 25, 'Bacalhau desfiado com batata palha, ovos e azeitonas'),
('Bife de Vaca Grelhado', 'Prato Principal', 7.50, 20, 20, 'Bife de vaca grelhado com batatas fritas e legumes'),
('Lasanha de Carne', 'Prato Principal', 5.00, 35, 35, 'Lasanha gratinada com molho bolonhesa e queijo'),
('Hambúrguer Vegetariano', 'Prato Principal', 5.00, 15, 15, 'Hambúrguer de grão-de-bico com batata frita e salada'),
('Peixe Grelhado', 'Prato Principal', 6.50, 20, 20, 'Peixe fresco grelhado com legumes cozidos e arroz'),
('Arroz de Pato', 'Prato Principal', 6.00, 25, 25, 'Arroz de pato tradicional com chouriço');

-- Inserir Refeições - Sopas
INSERT INTO meals (nome, categoria, preco, quantidade_diaria, quantidade_disponivel, descricao) VALUES
('Sopa de Legumes', 'Sopa', 2.00, 50, 50, 'Sopa caseira de legumes frescos da época'),
('Canja de Galinha', 'Sopa', 2.50, 30, 30, 'Canja tradicional portuguesa com arroz e galinha'),
('Creme de Abóbora', 'Sopa', 2.00, 40, 40, 'Creme suave de abóbora com gengibre');

-- Inserir Refeições - Saladas
INSERT INTO meals (nome, categoria, preco, quantidade_diaria, quantidade_disponivel, descricao) VALUES
('Salada Caesar', 'Salada', 4.50, 20, 20, 'Salada com alface, frango grelhado, croutons e molho caesar'),
('Salada de Atum', 'Salada', 4.00, 25, 25, 'Salada mista com atum, ovo cozido e azeitonas'),
('Salada Tropical', 'Salada', 4.50, 15, 15, 'Mix de folhas com manga, abacaxi e queijo feta');

-- Inserir Refeições - Sobremesas
INSERT INTO meals (nome, categoria, preco, quantidade_diaria, quantidade_disponivel, descricao) VALUES
('Pudim Caseiro', 'Sobremesa', 2.50, 30, 30, 'Pudim de ovos tradicional português'),
('Mousse de Chocolate', 'Sobremesa', 2.00, 40, 40, 'Mousse cremosa de chocolate negro'),
('Salada de Fruta', 'Sobremesa', 2.50, 35, 35, 'Salada de frutas frescas da época');

-- Inserir Refeições - Bebidas
INSERT INTO meals (nome, categoria, preco, quantidade_diaria, quantidade_disponivel, descricao) VALUES
('Sumo Natural de Laranja', 'Bebida', 1.50, 50, 50, 'Sumo de laranja natural espremido na hora'),
('Água Mineral', 'Bebida', 0.80, 100, 100, 'Água mineral sem gás 500ml'),
('Café', 'Bebida', 0.70, 80, 80, 'Café expresso');

-- Inserir alguns carregamentos de exemplo
INSERT INTO recharges (user_id, valor, data) VALUES
(1, 50.00, '2026-01-15 10:30:00'),
(2, 30.00, '2026-01-15 11:00:00'),
(3, 25.00, '2026-01-16 09:15:00'),
(4, 40.00, '2026-01-16 14:20:00'),
(5, 60.00, '2026-01-17 10:00:00'),
(6, 35.00, '2026-01-18 11:30:00'),
(7, 45.00, '2026-01-19 09:45:00'),
(8, 55.00, '2026-01-20 10:15:00');

-- Inserir algumas compras de exemplo
INSERT INTO purchases (user_id, meal_id, quantidade, valor_total, data) VALUES
-- João Silva
(1, 1, 1, 5.50, '2026-01-16 12:30:00'),  -- Frango Assado
(1, 8, 1, 2.00, '2026-01-16 12:30:00'),  -- Sopa de Legumes
(1, 2, 1, 6.00, '2026-01-17 13:00:00'),  -- Bacalhau à Brás

-- Maria Santos
(2, 5, 1, 5.00, '2026-01-16 12:45:00'),  -- Hambúrguer Vegetariano
(2, 11, 1, 4.50, '2026-01-16 12:45:00'), -- Salada Caesar
(2, 14, 1, 2.50, '2026-01-17 13:15:00'), -- Pudim

-- Pedro Costa
(3, 4, 1, 5.00, '2026-01-17 12:20:00'),  -- Lasanha
(3, 9, 1, 2.50, '2026-01-17 12:20:00'),  -- Canja

-- Rita Ferreira
(4, 3, 1, 7.50, '2026-01-18 13:00:00'),  -- Bife de Vaca
(4, 17, 1, 1.50, '2026-01-18 13:00:00'), -- Sumo de Laranja

-- Tiago Sousa
(5, 6, 1, 6.50, '2026-01-18 12:30:00'),  -- Peixe Grelhado
(5, 10, 1, 2.00, '2026-01-18 12:30:00'), -- Creme de Abóbora
(5, 15, 1, 2.00, '2026-01-19 13:00:00'), -- Mousse de Chocolate

-- Sofia Alves
(6, 7, 1, 6.00, '2026-01-19 12:45:00'),  -- Arroz de Pato
(6, 16, 1, 2.50, '2026-01-19 12:45:00'), -- Salada de Fruta

-- Miguel Rocha
(7, 1, 1, 5.50, '2026-01-20 13:00:00'),  -- Frango Assado
(7, 12, 1, 4.00, '2026-01-20 13:00:00'), -- Salada de Atum

-- Ana Pereira
(8, 2, 1, 6.00, '2026-01-20 12:30:00'),  -- Bacalhau à Brás
(8, 8, 1, 2.00, '2026-01-20 12:30:00'),  -- Sopa de Legumes
(8, 18, 1, 0.80, '2026-01-20 12:30:00'); -- Água Mineral

-- Verificação dos dados inseridos
SELECT 'Utilizadores inseridos:' as info;
SELECT COUNT(*) as total, tipo FROM users GROUP BY tipo;

SELECT 'Refeições inseridas:' as info;
SELECT COUNT(*) as total, categoria FROM meals GROUP BY categoria;

SELECT 'Carregamentos inseridos:' as info;
SELECT COUNT(*) as total FROM recharges;

SELECT 'Compras inseridas:' as info;
SELECT COUNT(*) as total FROM purchases;

SELECT 'Saldo total dos estudantes:' as info;
SELECT SUM(saldo) as saldo_total FROM users WHERE tipo = 'estudante';
