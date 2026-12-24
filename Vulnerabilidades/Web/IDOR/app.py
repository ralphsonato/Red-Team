from flask import Flask, render_template, request, redirect, url_for, session
from werkzeug.security import generate_password_hash, check_password_hash
import sqlite3
import os

app = Flask(__name__)
app.secret_key = os.environ.get("SECRET_KEY", "troque-essa-chave-antes-de-publicar")

DB_PATH = "banco.db"

def get_db():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    return conn

def init_db():
    conn = get_db()
    conn.execute("""
        CREATE TABLE IF NOT EXISTS usuarios (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            senha_hash TEXT NOT NULL
        )
    """)
    conn.commit()
    conn.close()

@app.route("/", methods=["GET", "POST"])
def login():
    erro = None
    if request.method == "POST":
        email = request.form.get("email")
        senha = request.form.get("senha")

        conn = get_db()
        usuario = conn.execute(
            "SELECT * FROM usuarios WHERE email = ?", (email,)
        ).fetchone()
        conn.close()

        if usuario and check_password_hash(usuario["senha_hash"], senha):
            session["usuario_id"] = usuario["id"]
            session["usuario_nome"] = usuario["nome"]
            return redirect(url_for('perfil', id=usuario[0]))
        else:
            erro = "Email ou senha inválidos."

    return render_template("login.html", erro=erro)

@app.route("/cadastro", methods=["GET", "POST"])
def cadastro():
    erro = None
    if request.method == "POST":
        nome = request.form.get("nome")
        email = request.form.get("email")
        senha = request.form.get("senha")
        senha_hash = generate_password_hash(senha)

        conn = get_db()
        try:
            conn.execute(
                "INSERT INTO usuarios (nome, email, senha_hash) VALUES (?, ?, ?)",
                (nome, email, senha_hash),
            )
            conn.commit()
            return redirect(url_for("login"))
        except sqlite3.IntegrityError:
            erro = "Esse email já está cadastrado."
        finally:
            conn.close()

    return render_template("cadastro.html", erro=erro)

@app.route('/perfil/<int:id>')
def perfil(id):
    if 'usuario_id' not in session:
        return redirect(url_for('login'))

    conn = get_db()
    usuario = conn.execute(
        'SELECT nome FROM usuarios WHERE id = ?', (id,)
    ).fetchone()
    conn.close()

    if usuario is None:
        return "Usuário não encontrado", 404

    return render_template('perfil.html', nome=usuario['nome'])

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('login'))

if __name__ == '__main__':
    init_db()
    app.run(debug=True)
