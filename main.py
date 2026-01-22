# main.py 
import tkinter as tk
from tkinter import ttk, messagebox
from database import conectar_bd, obter_refeicoes, registrar_compra

class SmartCanteenApp:
    def __init__(self):
        # 1. Cria a janela principal
        self.root = tk.Tk()
        self.root.title("SmartCanteen")
        self.root.geometry("800x600")  # Define um tamanho inicial

        # 2. Conecta à base de dados
        self.conn = conectar_bd()
        if self.conn is None:
            messagebox.showerror("Erro", "Não foi possível conectar à base de dados. A aplicação vai fechar.")
            self.root.destroy()
            return

        # 3. Constrói a interface do utilizador
        self.construir_interface()

    def construir_interface(self):
        """Cria todos os elementos visuais da janela."""
        # Barra de título
        lbl_titulo = tk.Label(self.root, text="Bem-vindo ao SmartCanteen", font=("Arial", 20))
        lbl_titulo.pack(pady=20)

        # Frame principal para organização
        frame_principal = tk.Frame(self.root)
        frame_principal.pack(fill="both", expand=True, padx=20, pady=10)

        # Botão de exemplo: Comprar Refeição
        btn_comprar = tk.Button(frame_principal, text="Comprar Refeição", 
                                command=self.abrir_janela_compra,
                                height=2, width=20)
        btn_comprar.pack(pady=10)

        # Botão de exemplo: Listar Refeições
        btn_listar = tk.Button(frame_principal, text="Ver Refeições Disponíveis", 
                               command=self.listar_refeicoes,
                               height=2, width=20)
        btn_listar.pack(pady=10)

        # Área para exibir dados (ex: lista de refeições)
        self.tree = ttk.Treeview(frame_principal, columns=("ID", "Nome", "Preço"), show="headings")
        self.tree.heading("ID", text="ID")
        self.tree.heading("Nome", text="Nome da Refeição")
        self.tree.heading("Preço", text="Preço (€)")
        self.tree.column("ID", width=50)
        self.tree.pack(fill="both", expand=True, pady=20)

        # Botão de sair
        btn_sair = tk.Button(self.root, text="Sair", command=self.root.quit, bg="lightcoral")
        btn_sair.pack(pady=20)

    def abrir_janela_compra(self):
        """Abre uma nova janela para realizar uma compra."""
        # Esta função será desenvolvida para ter campos de seleção
        sucesso = registrar_compra(self.conn, id_utilizador=1, id_refeicao=1)  # Exemplo com IDs fixos
        if sucesso:
            messagebox.showinfo("Sucesso", "Compra registada com sucesso!")
        else:
            messagebox.showerror("Erro", "Falha ao registar a compra.")

    def listar_refeicoes(self):
        """Preenche a tabela (Treeview) com refeições disponíveis."""
        # Limpa a tabela atual
        for item in self.tree.get_children():
            self.tree.delete(item)

        # Obtém dados da base de dados
        refeicoes = obter_refeicoes(self.conn)
        
        # Insere os dados na tabela
        for ref in refeicoes:
            self.tree.insert("", "end", values=ref)

    def gerar_relatorio_top_meals():
        """Mostra as 10 refeições mais vendidas."""
        conn = conectar_bd()
        cursor = conn.cursor()
        cursor.execute("SELECT * FROM view_top_meals")
        resultados = cursor.fetchall()
        conn.close()
        
        # Mostrar resultados numa nova janela ou na Treeview
        for row in resultados:
            print(f"{row[0]} - {row[1]} - Vendas: {row[3]}")

# Ponto de entrada da aplicação
if __name__ == "__main__":
    app = SmartCanteenApp()
    app.root.mainloop()
