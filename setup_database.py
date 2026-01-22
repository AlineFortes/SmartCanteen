# setup_database.py
import sqlite3
import os

def setup_database():
    """Cria e popula a base de dados a partir dos ficheiros SQL."""
    conn = sqlite3.connect('smartcanteen.db')
    cursor = conn.cursor()
    
    # Executar script de criação
    with open('sql/create_database.sql', 'r', encoding='utf-8') as f:
        cursor.executescript(f.read())
    
    # Executar script de dados (opcional - só se a BD estiver vazia)
    try:
        with open('sql/insert_sample_data.sql', 'r', encoding='utf-8') as f:
            cursor.executescript(f.read())
        print("Base de dados criada e populada com sucesso!")
    except sqlite3.IntegrityError:
        print("Base de dados já contém dados. Inserção ignorada.")
    
    conn.commit()
    conn.close()

if __name__ == "__main__":
    setup_database()