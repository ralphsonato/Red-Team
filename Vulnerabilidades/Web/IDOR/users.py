from app import init_db, get_db
from werkzeug.security import generate_password_hash

init_db()

usuarios = [
    (16, 'Dylan', 'dylan@gmail.com', generate_password_hash('123')),
    (22, 'Ralph Sonato', 'ralph@gmail.com', generate_password_hash('123456')),
    (58, 'Hackudo', 'hackudo@gmail.com', generate_password_hash('12345678')),
]

conn = get_db()
for id, nome, email, senha_hash in usuarios:
    conn.execute(
        'INSERT OR IGNORE INTO usuarios (id, nome, email, senha_hash) VALUES (?, ?, ?, ?)',
        (id, nome, email, senha_hash)
    )
conn.commit()
conn.close()
print('Usuários inseridos.')
