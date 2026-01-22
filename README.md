# SmartCanteen - Sistema de Gestão de Refeições Universitárias

![SmartCanteen Dashboard](https://img.shields.io/badge/Status-Operational-success)
![React](https://img.shields.io/badge/React-19.0.0-blue)
![Python](https://img.shields.io/badge/Python-3.11-yellow)
![SQLite](https://img.shields.io/badge/Database-SQLite-green)

## 📋 Índice

- [Introdução](#introdução)
- [Objetivos do Projeto](#objetivos-do-projeto)
- [Funcionalidades Implementadas](#funcionalidades-implementadas)
- [Estrutura do Código](#estrutura-do-código)
- [Modelação da Base de Dados](#modelação-da-base-de-dados)
- [Instalação e Execução](#instalação-e-execução)
- [Utilização do Sistema](#utilização-do-sistema)
- [Testes](#testes)
- [Conclusão](#conclusão)
- [Melhorias Futuras](#melhorias-futuras)
- [Referências Bibliográficas](#referências-bibliográficas)

---

## 📖 Introdução

O **SmartCanteen** é um sistema completo de gestão de refeições universitárias desenvolvido para automatizar e facilitar a administração de cantinas em instituições de ensino superior. O sistema permite a gestão de utilizadores (estudantes e funcionários), refeições, carregamentos de saldo, compras e relatórios estatísticos.

Este projeto foi desenvolvido como trabalho prático final da disciplina de **Base de Dados** do 2º ano, 1º semestre (2025/2026), integrando conceitos de modelação de dados, implementação em base de dados relacional e desenvolvimento de aplicações web.

### Tecnologias Utilizadas

- **Frontend**: React 19.0.0 + JavaScript
- **Backend**: Python 3.11 + FastAPI
- **Base de Dados**: SQLite 3
- **UI Framework**: Tailwind CSS + Lucide Icons
- **Autenticação**: JWT (JSON Web Tokens)
- **Segurança**: Bcrypt para hash de passwords

---

## 🎯 Objetivos do Projeto

### Objetivos Principais

1. **Desenvolver um modelo Entidade-Associação (EA)** completo identificando entidades, atributos, associações, cardinalidades e restrições
2. **Mapear o modelo EA para o modelo Relacional (MR)** garantindo normalização até à 3ª forma normal
3. **Implementar uma base de dados SQLite** com scripts de criação e dados de demonstração
4. **Desenvolver uma aplicação web funcional** em Python (FastAPI) e React
5. **Criar relatórios e estatísticas** sobre o uso do sistema

### Competências Desenvolvidas

- Análise e modelação de dados
- Programação web full-stack
- Gestão de bases de dados relacionais
- Implementação de APIs RESTful
- Design de interfaces de utilizador modernas

---

## ✨ Funcionalidades Implementadas

### 1. Gestão de Utilizadores

#### Estudantes
- Registo com nome, número, curso, email e saldo inicial
- Consulta de saldo disponível
- Histórico de transações

#### Funcionários
- Registo com nome, número, departamento e email
- Acesso às funcionalidades de gestão do sistema

#### Autenticação
- Sistema de login seguro com JWT
- Encriptação de passwords com Bcrypt
- Proteção de rotas sensíveis

### 2. Gestão de Refeições

- **Criar** novas refeições com:
  - Nome
  - Categoria (Prato Principal, Sopa, Salada, etc.)
  - Preço
  - Quantidade diária disponível
  - Descrição
- **Editar** informações de refeições existentes
- **Remover** refeições do menu
- **Controlo automático** de disponibilidade baseado em stock diário

### 3. Carregamentos de Saldo

- Funcionários podem registar carregamentos para estudantes
- Atualização automática do saldo do estudante
- Histórico completo de carregamentos com data e hora

### 4. Compras de Refeições

- Estudantes selecionam refeições disponíveis
- Verificação automática de:
  - Saldo suficiente
  - Stock disponível
- Atualização automática de:
  - Saldo do estudante
  - Quantidade disponível da refeição
- Registo completo da transação

### 5. Relatórios e Estatísticas

#### Dashboard Principal
- Total de utilizadores registados
- Total de refeições no menu
- Compras realizadas hoje
- Receita do dia

#### Relatórios Específicos
- **Refeições Mais Vendidas**: Top 10 refeições por volume de vendas
- **Total de Compras por Estudante**: Histórico individual detalhado
- **Movimentos Diários**: Todas as transações do dia
- **Vendas por Categoria**: Análise de receita por tipo de refeição

---

## 🏗️ Estrutura do Código

### Arquitetura do Sistema

```
/app
├── backend/                    # Backend Python/FastAPI
│   ├── server.py              # Servidor principal com rotas API
│   ├── smartcanteen.db        # Base de dados SQLite
│   ├── requirements.txt       # Dependências Python
│   └── .env                   # Variáveis de ambiente
│
├── frontend/                   # Frontend React
│   ├── src/
│   │   ├── App.js            # Componente principal
│   │   ├── App.css           # Estilos globais
│   │   └── index.js          # Ponto de entrada
│   ├── package.json          # Dependências Node.js
│   └── public/               # Ficheiros estáticos
│
└── README.md                  # Documentação (este ficheiro)
```

### Backend (FastAPI)

O backend está organizado em rotas RESTful seguindo as boas práticas:

#### Endpoints de Autenticação
- `POST /api/auth/register` - Registo de novos utilizadores
- `POST /api/auth/login` - Autenticação e geração de token JWT

#### Endpoints de Utilizadores
- `GET /api/users` - Listar todos os utilizadores
- `GET /api/users/{user_id}` - Obter detalhes de um utilizador

#### Endpoints de Refeições
- `POST /api/meals` - Criar nova refeição
- `GET /api/meals` - Listar todas as refeições
- `PUT /api/meals/{meal_id}` - Atualizar refeição
- `DELETE /api/meals/{meal_id}` - Remover refeição

#### Endpoints de Carregamentos
- `POST /api/recharges` - Registar carregamento de saldo
- `GET /api/recharges` - Listar todos os carregamentos

#### Endpoints de Compras
- `POST /api/purchases` - Realizar compra de refeição
- `GET /api/purchases` - Listar todas as compras

#### Endpoints de Relatórios
- `GET /api/dashboard` - Estatísticas do dashboard
- `GET /api/reports/top-meals` - Refeições mais vendidas
- `GET /api/reports/user-purchases/{user_id}` - Compras de um utilizador
- `GET /api/reports/sales-by-category` - Vendas por categoria

### Frontend (React)

O frontend é uma **Single Page Application (SPA)** com navegação por estados:

#### Componentes Principais
- `App` - Componente raiz com gestão de estado global
- `LoginForm` - Formulário de autenticação
- `Dashboard` - Painel com estatísticas principais
- `Users` - Gestão de utilizadores
- `Meals` - Gestão de refeições
- `Recharges` - Gestão de carregamentos
- `Purchases` - Gestão de compras
- `Reports` - Visualização de relatórios

#### Gestão de Estado
- React Hooks (`useState`, `useEffect`)
- LocalStorage para persistência de token JWT
- Axios para chamadas à API

---

## 💾 Modelação da Base de Dados

### Modelo Entidade-Associação (EA)

#### Entidades Identificadas

1. **Utilizador**
   - Atributos chave: `id`
   - Atributos: `nome`, `numero`, `tipo`, `curso/departamento`, `email`, `password_hash`, `saldo`, `created_at`

2. **Refeição**
   - Atributos chave: `id`
   - Atributos: `nome`, `categoria`, `preco`, `quantidade_diaria`, `quantidade_disponivel`, `descricao`, `created_at`

3. **Carregamento**
   - Atributos chave: `id`
   - Atributos: `user_id`, `valor`, `data`

4. **Compra**
   - Atributos chave: `id`
   - Atributos: `user_id`, `meal_id`, `quantidade`, `valor_total`, `data`

#### Associações

- **Utilizador → Carregamento** (1:N) - Um utilizador pode ter múltiplos carregamentos
- **Utilizador → Compra** (1:N) - Um utilizador pode fazer múltiplas compras
- **Refeição → Compra** (1:N) - Uma refeição pode ser comprada múltiplas vezes

### Modelo Relacional (MR)

#### Tabela: users
```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    numero TEXT UNIQUE NOT NULL,
    tipo TEXT NOT NULL,
    curso TEXT,
    departamento TEXT,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    saldo REAL DEFAULT 0.0,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
```

#### Tabela: meals
```sql
CREATE TABLE meals (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    categoria TEXT NOT NULL,
    preco REAL NOT NULL,
    quantidade_diaria INTEGER NOT NULL,
    quantidade_disponivel INTEGER NOT NULL,
    descricao TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
```

#### Tabela: recharges
```sql
CREATE TABLE recharges (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    valor REAL NOT NULL,
    data TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id)
);
```

#### Tabela: purchases
```sql
CREATE TABLE purchases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    meal_id INTEGER NOT NULL,
    quantidade INTEGER NOT NULL,
    valor_total REAL NOT NULL,
    data TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id),
    FOREIGN KEY (meal_id) REFERENCES meals (id)
);
```

### Normalização

O modelo está normalizado até à **3ª Forma Normal (3NF)**:

- **1NF**: Todos os atributos contêm valores atómicos
- **2NF**: Não existem dependências parciais (todas as tabelas têm chaves primárias simples)
- **3NF**: Não existem dependências transitivas

---

## 🚀 Instalação e Execução

### Pré-requisitos

- Python 3.11+
- Node.js 16+
- Yarn ou npm

### Instalação do Backend

```bash
cd /app/backend

# Instalar dependências
pip install -r requirements.txt

# O servidor inicia automaticamente via Supervisor
# Para reiniciar manualmente:
sudo supervisorctl restart backend
```

### Instalação do Frontend

```bash
cd /app/frontend

# Instalar dependências
yarn install

# O frontend inicia automaticamente via Supervisor
# Para reiniciar manualmente:
sudo supervisorctl restart frontend
```

### Acesso ao Sistema

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8001/api

### Credenciais de Teste

#### Estudante
- Email: `joao@email.com`
- Password: `password123`

#### Funcionário
- Email: `ana@email.com`
- Password: `password123`

---

## 📱 Utilização do Sistema

### 1. Login/Registo

1. Aceda a http://localhost:3000
2. Faça login com credenciais existentes ou crie uma nova conta
3. Escolha o tipo de utilizador (Estudante ou Funcionário)

### 2. Dashboard

Visualize estatísticas em tempo real:
- Total de utilizadores
- Total de refeições
- Compras do dia
- Receita do dia

### 3. Gestão de Utilizadores

1. Clique em "Utilizadores"
2. Visualize a lista completa
3. Adicione novos utilizadores com o botão "Adicionar Utilizador"

### 4. Gestão de Refeições

1. Clique em "Refeições"
2. Visualize as refeições em cards informativos
3. Adicione novas refeições com detalhes completos

### 5. Carregamentos

1. Clique em "Carregamentos"
2. Selecione um estudante
3. Insira o valor a carregar
4. Confirme a operação

### 6. Compras

1. Clique em "Compras"
2. Selecione o estudante
3. Selecione a refeição desejada
4. Defina a quantidade
5. O sistema verifica saldo e stock automaticamente

### 7. Relatórios

1. Clique em "Relatórios"
2. Visualize:
   - Refeições mais vendidas
   - Vendas por categoria

---

## 🧪 Testes

### Testes Funcionais Realizados

#### Autenticação
- ✅ Registo de novo utilizador
- ✅ Login com credenciais válidas
- ✅ Rejeição de credenciais inválidas
- ✅ Proteção de rotas com JWT

#### Gestão de Utilizadores
- ✅ Criação de estudantes
- ✅ Criação de funcionários
- ✅ Listagem de utilizadores
- ✅ Validação de emails únicos

#### Gestão de Refeições
- ✅ Criação de refeições
- ✅ Edição de refeições
- ✅ Remoção de refeições
- ✅ Controlo de stock diário

#### Carregamentos
- ✅ Carregamento de saldo
- ✅ Atualização automática do saldo
- ✅ Registo de histórico

#### Compras
- ✅ Verificação de saldo
- ✅ Verificação de stock
- ✅ Atualização automática de saldo e stock
- ✅ Registo de transação

#### Relatórios
- ✅ Dashboard com estatísticas
- ✅ Refeições mais vendidas
- ✅ Vendas por categoria

### Testes de API com cURL

```bash
# Testar dashboard
curl http://localhost:8001/api/dashboard

# Testar autenticação
curl -X POST http://localhost:8001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"joao@email.com","password":"password123"}'

# Listar refeições
curl http://localhost:8001/api/meals
```

---

## 🎓 Conclusão

O projeto **SmartCanteen** foi desenvolvido com sucesso, cumprindo todos os objetivos propostos no enunciado do trabalho prático. O sistema implementa todas as funcionalidades requeridas e demonstra a aplicação prática dos conceitos de base de dados aprendidos na disciplina.

### Objetivos Alcançados

✅ **Modelação de Dados**: Criação de modelo EA completo e mapeamento para MR normalizado (3NF)

✅ **Base de Dados**: Implementação em SQLite com scripts de criação e dados de demonstração

✅ **Aplicação Funcional**: Sistema web full-stack com React e FastAPI totalmente operacional

✅ **Funcionalidades**: Todas as funcionalidades especificadas foram implementadas:
- Gestão de utilizadores (estudantes e funcionários)
- Gestão de refeições com CRUD completo
- Sistema de carregamentos com atualização automática
- Sistema de compras com validações de saldo e stock
- Relatórios e estatísticas detalhados

✅ **Interface Gráfica**: UI moderna e intuitiva com design responsivo

✅ **Segurança**: Implementação de autenticação JWT e encriptação de passwords

### Aprendizagens

Durante o desenvolvimento deste projeto, foram consolidados conhecimentos sobre:

1. **Modelação de Bases de Dados**: Análise de requisitos, identificação de entidades e relacionamentos
2. **SQL**: Criação de tabelas, consultas complexas, joins e agregações
3. **APIs RESTful**: Estruturação de endpoints, validação de dados, tratamento de erros
4. **Desenvolvimento Web**: React para frontend, FastAPI para backend
5. **Segurança**: Autenticação, autorização, proteção de dados sensíveis
6. **Git**: Controlo de versões e boas práticas de desenvolvimento

---

## 🚀 Melhorias Futuras

### Funcionalidades Adicionais

1. **Sistema de Reservas**
   - Permitir que estudantes reservem refeições antecipadamente
   - Notificações de confirmação

2. **Pagamento Online**
   - Integração com sistemas de pagamento (MB Way, Multibanco)
   - Carregamento automático de saldo

3. **App Mobile**
   - Desenvolvimento de aplicação mobile nativa
   - Notificações push para promoções

4. **Gestão de Stock de Ingredientes**
   - Controlo de stock de matérias-primas
   - Alertas de reposição

5. **Sistema de Avaliações**
   - Permitir que estudantes avaliem refeições
   - Comentários e sugestões

6. **Dashboard Avançado**
   - Gráficos interativos com recharts
   - Análise de tendências
   - Exportação de relatórios em PDF/Excel

7. **Sistema de Promoções**
   - Descontos para utilizadores frequentes
   - Promoções por categoria
   - Happy hour

8. **Multilíngua**
   - Suporte para inglês e outros idiomas
   - Internacionalização completa

### Melhorias Técnicas

1. **Testes Automatizados**
   - Testes unitários com pytest (backend)
   - Testes E2E com Playwright (frontend)
   - Cobertura de código

2. **CI/CD**
   - Integração contínua com GitHub Actions
   - Deploy automatizado

3. **Documentação da API**
   - Swagger/OpenAPI automático
   - Postman collection

4. **Performance**
   - Cache com Redis
   - Otimização de queries
   - Lazy loading no frontend

5. **Migração para PostgreSQL**
   - Melhor performance para produção
   - Suporte a mais utilizadores simultâneos

---

## 📚 Referências Bibliográficas

### Documentação Oficial

1. **FastAPI**
   - https://fastapi.tiangolo.com/
   - Framework moderno para APIs em Python

2. **React**
   - https://react.dev/
   - Biblioteca JavaScript para interfaces de utilizador

3. **SQLite**
   - https://www.sqlite.org/docs.html
   - Base de dados relacional embebida

4. **Tailwind CSS**
   - https://tailwindcss.com/docs
   - Framework CSS utility-first

5. **JWT**
   - https://jwt.io/
   - JSON Web Tokens para autenticação

### Tutoriais e Artigos

6. **RESTful API Design**
   - REST API Tutorial: https://restfulapi.net/

7. **Database Normalization**
   - https://www.geeksforgeeks.org/database-normalization-normal-forms/

8. **React Hooks**
   - https://react.dev/reference/react

### Livros

9. **"Designing Data-Intensive Applications"** - Martin Kleppmann
   - O'Reilly Media, 2017

10. **"Learning SQL"** - Alan Beaulieu
    - O'Reilly Media, 2020

---

## 👥 Autor

**Projeto SmartCanteen**
- Disciplina: Base de Dados
- Ano: 2º Ano - 1º Semestre
- Ano Letivo: 2025/2026

---

## 📄 Licença

Este projeto foi desenvolvido para fins educacionais no âmbito da disciplina de Base de Dados.

---

## 📞 Suporte

Para questões ou problemas relacionados com o sistema:
- Email: smartcanteen@universidade.pt
- Issues: GitHub Repository

---

**SmartCanteen** - Transformando a gestão de cantinas universitárias! 🍽️
