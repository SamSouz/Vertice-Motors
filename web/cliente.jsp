
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    boolean modoCadastro = Boolean.TRUE.equals(request.getAttribute("modoCadastro"));
    String erro = (String) request.getAttribute("erro");
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Acesso do Cliente | Vértice Motors</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            background: #101010;
            font-family: Arial, sans-serif;
            color: white;
        }

        .container {
            width: 100%;
            max-width: 430px;
            padding: 35px;
            background: #1b1b1b;
            border: 1px solid #39301c;
            border-radius: 12px;
        }

        .logo {
            display: block;
            width: 180px;
            max-width: 80%;
            margin: 0 auto 25px;
        }

        h1 {
            text-align: center;
            color: #d6ad55;
            margin-bottom: 10px;
            font-size: 26px;
        }

        .subtitulo {
            text-align: center;
            color: #aaa;
            font-size: 14px;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin: 16px 0 8px;
            color: #ddd;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #444;
            border-radius: 6px;
            background: #101010;
            color: white;
            outline: none;
        }

        input:focus {
            border-color: #d6ad55;
        }

        button {
            width: 100%;
            padding: 14px;
            margin-top: 25px;
            border: none;
            border-radius: 6px;
            background: #d6ad55;
            color: #101010;
            font-weight: bold;
            cursor: pointer;
            font-size: 15px;
        }

        button:hover {
            background: #edc66e;
        }

        .alternar {
            text-align: center;
            margin-top: 22px;
            color: #aaa;
            font-size: 14px;
        }

        .alternar a, .voltar {
            color: #d6ad55;
            text-decoration: none;
        }

        .voltar {
            display: block;
            text-align: center;
            margin-top: 25px;
            font-size: 14px;
        }

        .erro {
            padding: 12px;
            margin-bottom: 15px;
            border: 1px solid #8d3939;
            border-radius: 6px;
            background: #351919;
            color: #ffaaaa;
            text-align: center;
            font-size: 13px;
        }
    </style>
</head>

<body>

    <main class="container">

        <img
            class="logo"
            src="<%= ctx %>/images/logo.png"
            alt="Vértice Motors">

        <h1>
            <%= modoCadastro ? "Criar conta" : "Área do Cliente" %>
        </h1>

        <p class="subtitulo">
            <%= modoCadastro
                ? "Cadastre-se para conhecer nossos veículos."
                : "Entre para acessar nosso catálogo de veículos." %>
        </p>

        <% if (erro != null) { %>
            <div class="erro">
                <%= erro %>
            </div>
        <% } %>

        <form action="<%= ctx %>/ClienteServlet" method="POST">

            <input
                type="hidden"
                name="acao"
                value="<%= modoCadastro ? "cadastrar" : "entrar" %>">

            <% if (modoCadastro) { %>

                <label for="nome">Nome completo</label>
                <input
                    type="text"
                    id="nome"
                    name="nome"
                    maxlength="120"
                    required>

            <% } %>

            <label for="email">E-mail</label>
            <input
                type="email"
                id="email"
                name="email"
                maxlength="160"
                required>

            <label for="senha">Senha</label>
            <input
                type="password"
                id="senha"
                name="senha"
                minlength="4"
                required>

            <button type="submit">
                <%= modoCadastro ? "Cadastrar" : "Entrar" %>
            </button>

        </form>

        <div class="alternar">

            <% if (modoCadastro) { %>

                Já possui uma conta?
                <a href="<%= ctx %>/ClienteServlet">
                    Fazer login
                </a>

            <% } else { %>

                Ainda não possui uma conta?
                <a href="<%= ctx %>/ClienteServlet?modo=cadastro">
                    Cadastre-se
                </a>

            <% } %>

        </div>

        <a class="voltar" href="<%= ctx %>/acesso.jsp">
            Voltar à escolha de acesso
        </a>

    </main>

</body>
</html>
