
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();
    String erro = (String) request.getAttribute("erro");
%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Funcionário | Vértice Motors</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            background: #101010;
            color: white;
            font-family: Arial, sans-serif;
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
        }

        .subtitulo {
            text-align: center;
            color: #aaa;
            margin-bottom: 25px;
            font-size: 14px;
        }

        label {
            display: block;
            margin: 16px 0 8px;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #444;
            border-radius: 6px;
            background: #101010;
            color: white;
        }

        input:focus {
            outline: none;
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
        }

        button:hover {
            background: #edc66e;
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

        .voltar {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #d6ad55;
            text-decoration: none;
            font-size: 14px;
        }
    </style>
</head>

<body>

    <main class="container">

        <img class="logo"
             src="<%= ctx %>/images/logo.png"
             alt="Vértice Motors">

        <h1>Acesso do Funcionário</h1>

        <p class="subtitulo">
            Entre com sua conta administrativa.
        </p>

        <% if (erro != null) { %>
            <div class="erro"><%= erro %></div>
        <% } %>

        <form action="<%= ctx %>/LoginServlet" method="POST">

            <input type="hidden" name="acao" value="entrar">

            <label for="email">E-mail</label>
            <input type="email"
                   id="email"
                   name="email"
                   required>

            <label for="senha">Senha</label>
            <input type="password"
                   id="senha"
                   name="senha"
                   required>

            <button type="submit">Entrar</button>

        </form>

        <a class="voltar" href="<%= ctx %>/acesso.jsp">
            Voltar à escolha de acesso
        </a>

    </main>

</body>
</html>
