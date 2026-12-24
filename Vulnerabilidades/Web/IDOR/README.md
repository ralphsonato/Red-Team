# IDOR - Insecure Direct Object Reference

Este projeto é uma aplicação web intencionalmente vulnerável, construída para demonstrar de forma prática a vulnerabilidade **IDOR**.

## Sobre a vulnerabilidade

IDOR ocorre quando uma aplicação expõe uma referência direta a um objeto interno, como o ID de um registro no banco de dados, sem validar se o usuário autenticado tem permissão para acessar aquele recurso específico. Isso permite que um atacante manipule esse identificador, geralmente direto na URL, e acesse dados de outros usuários sem precisar de credenciais adicionais.

## Sobre o projeto

A aplicação simula um fluxo comum de autenticação: cadastro, login e uma página de perfil. A falha está na rota de perfil, que busca o usuário pelo ID informado na URL sem verificar se esse ID corresponde ao usuário logado na sessão atual. Com isso, basta estar autenticado com qualquer conta para visualizar o perfil de qualquer outro usuário, apenas trocando o número na URL.

## Stack utilizada

- Python 3 e Flask
- SQLite (`sqlite3` nativo do Python)
- Tailwind CSS via CDN
- JavaScript, para alternância entre tema claro e escuro

## Estrutura do projeto

```
IDOR/
├── static/
│   └── theme.js
├── templates/
│   ├── cadastro.html
│   ├── login.html
│   └── perfil.html
├── app.py
├── users.py
├── requirements.txt
└── .gitignore
```

## Como executar

1. Clone este repositório ou baixe esta pasta.
2. (Opcional, mas recomendado) crie e ative um ambiente virtual.
3. Instale as dependências:
   ```bash
   pip install -r requirements.txt
   ```
4. Crie o banco de dados e os usuários de teste:
   ```bash
   python users.py
   ```
5. Inicie a aplicação:
   ```bash
   python app.py
   ```
6. Acesse `http://127.0.0.1:5000` no navegador.

## Contas de teste

O script `users.py` já insere três usuários pré-cadastrados no banco, para facilitar a demonstração sem precisar passar pelo formulário de cadastro:

| ID | Nome         | Email               | Senha     |
|----|--------------|----------------------|-----------|
| 16 | Dylan        | dylan@gmail.com      | 123       |
| 22 | Ralph Sonato | ralph@gmail.com      | 123456    |
| 58 | Hackudo      | hackudo@gmail.com    | 12345678  |

## Reproduzindo a vulnerabilidade

1. Crie sua própria conta pela tela de cadastro e faça login normalmente.
2. Repare que, após o login, você é redirecionado para `/perfil/<seu-id>`.
3. Altere manualmente o número na URL para um dos IDs já existentes no banco, como 16, 22 ou 58.
4. A aplicação exibe o perfil de outro usuário normalmente, mesmo sem nenhuma relação entre ele e a conta recém-criada que está autenticada na sessão.

## Aviso

Este projeto foi criado exclusivamente para fins de estudo e de demonstração.

