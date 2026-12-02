
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Acesso | Vértice Motors</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --gold: #c9a45c;
            --gold-light: #e4c47f;
            --black: #090909;
            --panel: #151515;
            --text: #f5f5f5;
            --muted: #999999;
        }

        body {
            min-height: 100vh;
            background:
                radial-gradient(ellipse at 50% 35%, #292116 0%, transparent 48%),
                var(--black);
            color: var(--text);
            font-family: 'Montserrat', Arial, sans-serif;
            overflow-x: hidden;
        }

        /* CABEÇALHO */

        header {
            height: 95px;
            padding: 0 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid rgba(201,164,92,.15);
            background: rgba(9,9,9,.85);
        }

        .logo {
            width: 190px;
            max-height: 70px;
            object-fit: contain;
        }

        .header-info {
            display: flex;
            align-items: center;
            gap: 10px;
            color: #aaa;
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .status {
            width: 7px;
            height: 7px;
            background: var(--gold);
            border-radius: 50%;
            box-shadow: 0 0 10px var(--gold);
        }

        /* CONTEÚDO PRINCIPAL */

        main {
            width: 100%;
            max-width: 1150px;
            margin: 0 auto;
            padding: 85px 30px 65px;
            text-align: center;
        }

        .eyebrow {
            color: var(--gold);
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 5px;
            text-transform: uppercase;
            margin-bottom: 22px;
        }

        h1 {
            font-size: clamp(32px, 5vw, 52px);
            font-weight: 700;
            letter-spacing: -2px;
            line-height: 1.2;
            margin-bottom: 18px;
        }

        h1 span {
            color: var(--gold-light);
        }

        .intro {
            max-width: 570px;
            margin: 0 auto;
            color: var(--muted);
            font-size: 14px;
            line-height: 1.9;
        }

        .divider {
            width: 55px;
            height: 2px;
            background: var(--gold);
            margin: 35px auto 45px;
        }

        /* CARTÕES */

        .cards {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 25px;
            max-width: 850px;
            margin: 0 auto;
            text-align: left;
        }

        .card {
            position: relative;
            min-height: 315px;
            padding: 36px;
            display: flex;
            flex-direction: column;
            background: linear-gradient(145deg, #1d1d1d, #111111);
            border: 1px solid #35302a;
            border-radius: 9px;
            text-decoration: none;
            color: white;
            overflow: hidden;
            transition: .3s ease;
        }

        .card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, transparent, var(--gold), transparent);
            opacity: .5;
            transition: .3s;
        }

        .card:hover {
            transform: translateY(-7px);
            border-color: var(--gold);
            box-shadow: 0 18px 45px rgba(0,0,0,.4);
        }

        .card:hover::before {
            opacity: 1;
        }

        .icon-box {
            width: 58px;
            height: 58px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid rgba(201,164,92,.4);
            border-radius: 8px;
            color: var(--gold-light);
            margin-bottom: 28px;
            background: rgba(201,164,92,.07);
        }

        .icon-box svg {
            width: 27px;
            height: 27px;
            stroke: currentColor;
            fill: none;
            stroke-width: 1.5;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .card-label {
            color: var(--gold);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .card h2 {
            font-size: 23px;
            font-weight: 600;
            margin-bottom: 13px;
        }

        .card p {
            color: #999;
            font-size: 12px;
            line-height: 1.9;
            max-width: 310px;
        }

        .card-action {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: auto;
            padding-top: 30px;
            color: var(--gold-light);
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .arrow {
            font-size: 22px;
            transition: transform .3s;
        }

        .card:hover .arrow {
            transform: translateX(6px);
        }

        /* RODAPÉ */

        footer {
            padding: 25px 20px;
            border-top: 1px solid rgba(201,164,92,.12);
            text-align: center;
            color: #666;
            font-size: 10px;
            letter-spacing: 1.5px;
        }

        footer span {
            color: var(--gold);
        }

        /* RESPONSIVIDADE */

        @media (max-width: 650px) {

            header {
                height: 80px;
                padding: 0 20px;
            }

            .logo {
                width: 145px;
            }

            .header-info {
                font-size: 9px;
                letter-spacing: 1px;
            }

            main {
                padding: 65px 20px 50px;
            }

            h1 {
                letter-spacing: -1px;
            }

            .cards {
                grid-template-columns: 1fr;
                gap: 18px;
            }

            .card {
                min-height: 285px;
                padding: 28px;
            }
        }

    </style>
</head>

<body>

    <header>

        <img
            class="logo"
            src="<%= ctx %>/images/logo.png"
            alt="Vértice Motors">

        <div class="header-info">
            <span class="status"></span>
            Acesso à plataforma
        </div>

    </header>

    <main>

        <div class="eyebrow">
            Vértice Motors
        </div>

        <h1>
            Excelência em cada<br>
            <span>detalhe.</span>
        </h1>

        <p class="intro">
            Seja bem-vindo à nossa plataforma.
            Selecione seu perfil de acesso para continuar
            e aproveitar a experiência Vértice Motors.
        </p>

        <div class="divider"></div>

        <section class="cards">

            <!-- FUNCIONÁRIO -->

            <a class="card"
               href="<%= ctx %>/funcionario.jsp">

                <div class="icon-box">
                    <svg viewBox="0 0 24 24">
                        <path d="M16 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                        <circle cx="10" cy="7" r="4"/>
                        <path d="M20 8v6"/>
                        <path d="M23 11h-6"/>
                    </svg>
                </div>

                <div class="card-label">
                    Área restrita
                </div>

                <h2>Funcionário</h2>

                <p>
                    Acesse o ambiente administrativo para
                    gerenciar veículos e acompanhar as
                    operações da concessionária.
                </p>

                <div class="card-action">
                    Acessar sistema
                    <span class="arrow">→</span>
                </div>

            </a>

            <!-- CLIENTE -->

            <a class="card"
               href="<%= ctx %>/ClienteServlet">

                <div class="icon-box">
                    <svg viewBox="0 0 24 24">
                        <circle cx="12" cy="8" r="4"/>
                        <path d="M4 21a8 8 0 0 1 16 0"/>
                    </svg>
                </div>

                <div class="card-label">
                    Experiência Vértice
                </div>

                <h2>Cliente</h2>

                <p>
                    Entre na sua conta ou cadastre-se para
                    explorar nosso catálogo e conhecer
                    os veículos disponíveis.
                </p>

                <div class="card-action">
                    Explorar veículos
                    <span class="arrow">→</span>
                </div>

            </a>

        </section>

    </main>

    <footer>
        © 2026 <span>VÉRTICE MOTORS</span> — TODOS OS DIREITOS RESERVADOS
    </footer>

</body>
</html>
