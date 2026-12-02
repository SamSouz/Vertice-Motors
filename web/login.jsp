
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login | Vértice Motors</title>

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
            font-family: Arial, sans-serif;
            background: #101010;
            color: #fff;
        }

        .login-container {
            width: 100%;
            max-width: 420px;
            padding: 40px 35px;
            background: #1b1b1b;
            border: 1px solid #39301c;
            border-radius: 12px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.4);
        }

        .logo {
            text-align: center;
            margin-bottom: 30px;
        }

        .logo img {
            width: 180px;
            max-width: 100%;
            object-fit: contain;
        }

        h1 {
            color: #d6ad55;
            text-align: center;
            font-size: 25px;
            margin-bottom: 10px;
        }

        .subtitulo {
            color: #aaa;
            text-align: center;
            font-size: 14px;
            margin-bottom: 28px;
            line-height: 1.5;
        }

        .campo {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #ddd;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #444;
            border-radius: 6px;
            background: #111;
            color: #fff;
            outline: none;
            font-size: 14px;
        }

        input:focus {
            border-color: #d6ad55;
        }

        button {
            width: 100%;
            padding: 14px;
            margin-top: 8px;
            background: #d6ad55;
            border: none;
            border-radius: 6px;
            color: #111;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        button:hover {
            background: #edc875;
        }

        .erro {
            padding: 12px;
            margin-bottom: 18px;
            border: 1px solid #8d3333;
            border-radius: 6px;
            background: #381d1d;
            color: #ffbaba;
            font-size: 13px;
            text-align: center;
        }

        .voltar {
            display: block;
            margin-top: 25px;
            text-align: center;
            color: #d6ad55;
            text-decoration: none;
            font-size: 13px;
        }

        .voltar:hover {
            text-decoration: underline;
        }

        .aviso {
            margin-top: 18px;
            color: #999;
            text-align: center;
            font-size: 12px;
            line-height: 1.5;
        }
    </style>
</head>

<body>

    <main class="login-container">

        <div class="logo">
            <img
                src="${pageContext.request.contextPath}/images/logo.png"
                alt="Vértice Motors">
        </div>

        <h1>
            ${requestScope.primeiroAcesso
                ? 'Criar administrador'
                : 'Acesso administrativo'}
        </h1>

        <p class="subtitulo">
            ${requestScope.primeiroAcesso
                ? 'Configure o primeiro acesso ao painel da Vértice Motors.'
                : 'Entre com suas credenciais para acessar o painel.'}
        </p>

        <% if (request.getAttribute("erro") != null) { %>
            <div class="erro">
                <%= request.getAttribute("erro") %>
            </div>
        <% } %>

        <form
            action="${pageContext.request.contextPath}/LoginServlet"
            method="POST">

            <% if (Boolean.TRUE.equals(request.getAttribute("primeiroAcesso"))) { %>

                <input type="hidden" name="acao" value="criarAdmin">

                <div class="campo">
                    <label for="nome">Nome completo</label>
                    <input
                        type="text"
                        id="nome"
                        name="nome"
                        maxlength="120"
                        autocomplete="name"
                        required>
                </div>

            <% } else { %>

                <input type="hidden" name="acao" value="entrar">

            <% } %>

            <div class="campo">
                <label for="email">E-mail / usuário</label>
                <input
                    type="email"
                    id="email"
                    name="email"
                    maxlength="160"
                    autocomplete="username"
                    required>
            </div>

            <div class="campo">
                <label for="senha">Senha</label>
                <input
                    type="password"
                    id="senha"
                    name="senha"
                    minlength="4"
                    autocomplete="current-password"
                    required>
            </div>

            <button type="submit">
                ${requestScope.primeiroAcesso
                    ? 'Criar primeiro administrador'
                    : 'Entrar no painel'}
            </button>

        </form>

        <p class="aviso">
            Área restrita da administração.
        </p>

        <a class="voltar"
           href="${pageContext.request.contextPath}/index.html">
            Voltar para o site
        </a>

    </main>

</body>
</html>
