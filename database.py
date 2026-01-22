# database.py 
import sqlite3
import mysql.connector # type: ignore
import sys

# SQLite constants
DB_NAME_SQLITE = "smartcanteen.db"
DB_TABLES_SQLITE = "SELECT name FROM sqlite_master WHERE type='table';"

# MySQL constants (Localhost)
DB_SERVER_MYSQL = "localhost"  # Localhost em vez do servidor remoto
DB_PORT_MYSQL = "3306"         # Porta padrão do MySQL
DB_NAME_MYSQL = "smartcanteen"    # Nome da base de dados local
DB_USER_MYSQL = "root"         # Utilizador padrão do MySQL local
DB_PWD_MYSQL = ""              # Palavra-passe vazia (ajuste conforme necessário)
DB_TABLES_MYSQL = ("SELECT table_name FROM information_schema.tables "
                   "WHERE table_type='BASE TABLE' and table_schema='" + DB_NAME_MYSQL + "';")

def conectar_bd():
    try:
        connection = sqlite3.connect('smartcanteen.db') 
        print("Conexão à BD estabelecida.")
        return connection
    except sqlite3.Error as error:
        print(f"Erro ao conectar à base de dados: {error}")
        return None

def autenticar_utilizador(numero, password_hash):
    """Verifica as credenciais de um utilizador."""
    conn = conectar_bd()
    cursor = conn.cursor()
    cursor.execute("""
        SELECT id, nome, tipo, curso, departamento, saldo 
        FROM users 
        WHERE numero = ? AND password_hash = ?
    """, (numero, password_hash))
    user = cursor.fetchone()
    conn.close()
    return user  # Retorna None se falhar

def obter_refeicoes(conn):
    cursor = conn.cursor()
    cursor.execute("SELECT id, nome, preco FROM Refeicao WHERE quantidade_diaria > 0")
    return cursor.fetchall()  # Retorna uma lista de tuplos

def obter_refeicoes_disponiveis():
    """Retorna todas as refeições com stock disponível."""
    conn = conectar_bd()
    cursor = conn.cursor()
    cursor.execute("""
        SELECT id, nome, categoria, preco, quantidade_disponivel 
        FROM meals 
        WHERE quantidade_disponivel > 0 
        ORDER BY categoria, nome
    """)
    refeicoes = cursor.fetchall()
    conn.close()
    return refeicoes

def registrar_compra(user_id, meal_id, quantidade):
    """Regista uma compra e atualiza stock e saldo."""
    conn = conectar_bd()
    cursor = conn.cursor()
    
    try:
        # 1. Obter preço da refeição
        cursor.execute("SELECT preco FROM meals WHERE id = ?", (meal_id,))
        preco = cursor.fetchone()[0]
        valor_total = preco * quantidade
        
        # 2. Verificar saldo do utilizador
        cursor.execute("SELECT saldo FROM users WHERE id = ?", (user_id,))
        saldo_atual = cursor.fetchone()[0]
        
        if saldo_atual < valor_total:
            return False, "Saldo insuficiente"
        
        # 3. Verificar stock
        cursor.execute("SELECT quantidade_disponivel FROM meals WHERE id = ?", (meal_id,))
        stock = cursor.fetchone()[0]
        if stock < quantidade:
            return False, "Stock insuficiente"
        
        # 4. Executar transação
        # 4a. Inserir compra
        cursor.execute("""
            INSERT INTO purchases (user_id, meal_id, quantidade, valor_total)
            VALUES (?, ?, ?, ?)
        """, (user_id, meal_id, quantidade, valor_total))
        
        # 4b. Atualizar saldo do utilizador
        cursor.execute("""
            UPDATE users SET saldo = saldo - ? WHERE id = ?
        """, (valor_total, user_id))
        
        # 4c. Atualizar stock da refeição
        cursor.execute("""
            UPDATE meals 
            SET quantidade_disponivel = quantidade_disponivel - ? 
            WHERE id = ?
        """, (quantidade, meal_id))
        
        conn.commit()
        return True, "Compra registada com sucesso"
        
    except sqlite3.Error as e:
        conn.rollback()
        return False, f"Erro na base de dados: {e}"
    finally:
        conn.close()

def LigarBd():
    try:
        sgbd = input('Introduza 1 ou 2 (1-SQLite ou 2 -MySQL): ')
        op = int(sgbd)

        if op == 1:
            # Conectar ao SQLite
            connection = sqlite3.connect(DB_NAME_SQLITE)
            sqlGetDBtables = DB_TABLES_SQLITE
        elif op == 2:
            # Conectar ao MySQL em localhost
            connection = mysql.connector.connect(
                host=DB_SERVER_MYSQL,
                port=DB_PORT_MYSQL,
                database=DB_NAME_MYSQL,
                user=DB_USER_MYSQL,
                password=DB_PWD_MYSQL
            )
            sqlGetDBtables = DB_TABLES_MYSQL
        else:
            print("Opção inválida.")
            return None

        # Mostrar tabelas na base de dados selecionada
        cursor = connection.cursor()
        cursor.execute(sqlGetDBtables)
        tables = cursor.fetchall()
        print("Tabelas na base de dados selecionada:")
        for tableName in tables:
            print("   Tabela: " + tableName[0])

        return connection

    except (sqlite3.Error, mysql.connector.Error) as error:
        print("Erro ao conectar à base de dados:\n", error)
    except ValueError:
        print("Entrada inválida. Por favor, insira 1 ou 2.")
    except Exception as e:
        print("Erro inesperado:\n", e)

    return None

def print_result(conn, query):
    try:
        cursor = conn.cursor()
        cursor.execute(query)
        
        # Obter cabeçalhos das colunas
        columns = cursor.description
        nCols = len(columns)
        headers = [i[0] for i in columns]

        # Imprimir cabeçalhos
        print("+----------------------" * nCols + "+")
        for column in headers:
            print("| %-20s " % column, end="")
        print("|")
        print("+----------------------" * nCols + "+")

        # Imprimir resultados
        data = cursor.fetchall()
        for row in data:
            for item in row:
                print("| %-20s " % item, end="")
            print("|")
            print("+----------------------" * nCols + "+")

        cursor.close()
    except (sqlite3.Error, mysql.connector.Error) as error:
        print("Erro ao executar a consulta:\n", error)
    except Exception as e:
        print("Erro inesperado:\n", e)
        
