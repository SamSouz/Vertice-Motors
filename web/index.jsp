
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%
    request.setAttribute("paginaAtiva", "inicio");
    String contexto = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Vértice Motors | Excelência em Automóveis</title>

    <meta name="description"
          content="Encontre seu próximo veículo na Vértice Motors. Qualidade, confiança e sofisticação.">

    <link rel="stylesheet" href="<%= contexto %>/css/style.css">
    <script src="<%= contexto %>/js/script.js" defer></script>

    <style>
        * {
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            margin: 0;
            background: #111315;
            color: #f5f5f5;
        }

        .site-header {
            width: 100%;
            min-height: 95px;
            background: #191b1e;
            border-bottom: 2px solid #d4ad62;
            padding: 15px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 25px;
            flex-wrap: wrap;
        }

        .site-header .logo img {
            width: 180px;
            max-width: 100%;
            height: auto;
            display: block;
        }

        .site-header nav {
            display: flex;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
            gap: 25px;
        }

        .site-header nav a {
            color: #f5f5f5;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            transition: .2s;
        }

        .site-header nav a:hover,
        .site-header nav a.active {
            color: #d4ad62;
        }

        .header-account {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 14px;
            flex-wrap: wrap;
        }

        .header-account .user-name {
            color: #d6d0c5;
            font-size: 13px;
        }

        .header-account a {
            text-decoration: none;
            white-space: nowrap;
        }

        .header-account .account-link {
            color: #d6b36a;
            font-weight: 600;
        }

        .header-account .admin-link {
            color: #111;
            background: #d6b36a;
            padding: 10px 14px;
            border-radius: 5px;
            font-size: 13px;
            font-weight: 700;
        }

        .header-account .logout-link {
            color: #ddd;
            font-size: 13px;
        }

        /* INÍCIO */

        .hero {
            min-height: 590px;
            display: flex;
            align-items: center;
            background:
                linear-gradient(90deg,
                    rgba(12, 13, 15, .97) 0%,
                    rgba(12, 13, 15, .85) 48%,
                    rgba(12, 13, 15, .35) 100%),
                url("<%= contexto %>/images/hero-carros.jpg") center/cover no-repeat,
                #191b1e;
            padding: 80px 8%;
        }

        .hero-content {
            max-width: 680px;
        }

        .tag {
            display: inline-block;
            color: #d4ad62;
            border: 1px solid rgba(212,173,98,.5);
            padding: 9px 16px;
            border-radius: 30px;
            font-size: 12px;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 22px;
        }

        .hero h1 {
            font-size: clamp(36px, 5vw, 64px);
            line-height: 1.12;
            margin: 0 0 22px;
            color: #fff;
        }

        .hero h1 span {
            color: #d4ad62;
        }

        .hero p {
            color: #c2c2c2;
            font-size: 17px;
            line-height: 1.8;
            max-width: 580px;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            background: #d4ad62;
            color: #111315;
            text-decoration: none;
            padding: 15px 25px;
            border-radius: 5px;
            font-weight: bold;
            transition: .2s;
        }

        .btn:hover {
            background: #e5c17d;
            transform: translateY(-2px);
        }

        /* SOBRE NÓS */

        .destaques {
            padding: 95px 8%;
            text-align: center;
            background: #191b1e;
        }

        .destaques .tag {
            margin-bottom: 18px;
        }

        .destaques h2,
        .section-title h2 {
            font-size: clamp(28px, 4vw, 42px);
            margin: 0 0 22px;
            color: #fff;
        }

        .destaques h2 span,
        .section-title h2 span {
            color: #d4ad62;
        }

        .destaques p {
            color: #b8b8b8;
            max-width: 850px;
            margin: 0 auto;
            font-size: 16px;
            line-height: 1.9;
        }

        .sobre-grid {
            max-width: 1100px;
            margin: 55px auto 0;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .sobre-card {
            background: #222529;
            border: 1px solid #34383d;
            padding: 30px 22px;
            border-radius: 9px;
        }

        .sobre-card .numero {
            color: #d4ad62;
            font-size: 28px;
            font-weight: bold;
        }

        .sobre-card h3 {
            color: #fff;
            margin: 15px 0 10px;
        }

        .sobre-card p {
            font-size: 14px;
            line-height: 1.7;
        }

        /* CONTATO */

        .section {
            padding: 90px 8%;
            text-align: center;
            background: #111315;
        }

        .section-title {
            margin-bottom: 30px;
        }

        .section-title p {
            color: #b8b8b8;
            line-height: 1.7;
        }

        .contato-box {
            max-width: 750px;
            margin: 35px auto 0;
            background: #191b1e;
            border: 1px solid #34383d;
            border-radius: 10px;
            padding: 35px;
        }

        .contato-box p {
            color: #b8b8b8;
            line-height: 1.8;
            margin-bottom: 25px;
        }

        /* RODAPÉ */

        footer {
            background: #191b1e;
            border-top: 1px solid #34383d;
            padding: 25px 15px;
            text-align: center;
        }

        footer p {
            color: #aaa;
            font-size: 13px;
            margin: 0;
        }

        @media (max-width: 900px) {
            .site-header {
                justify-content: center;
            }

            .site-header nav {
                gap: 15px;
            }

            .header-account {
                width: 100%;
            }
        }

        @media (max-width: 650px) {
            .hero {
                min-height: 500px;
                padding: 60px 7%;
            }

            .hero p {
                font-size: 15px;
            }

            .destaques,
            .section {
                padding: 65px 7%;
            }

            .sobre-grid {
                grid-template-columns: 1fr;
            }

            .contato-box {
                padding: 25px 18px;
            }
        }
    </style>
</head>

<body>

    <!-- CABEÇALHO COMPARTILHADO -->

    <jsp:include page="/includes/cabecalho.jsp" />

    <main>

        <!-- INÍCIO -->

        <section class="hero" id="inicio">

            <div class="hero-content">

                <div class="tag">Vértice Motors</div>

                <h1>
                    Encontre o carro que representa
                    <span>seu próximo nível.</span>
                </h1>

                <p>
                    Uma seleção especial de veículos para quem valoriza
                    qualidade, sofisticação e uma experiência diferenciada.
                    Descubra seu próximo veículo com a Vértice Motors.
                </p>

                <a href="<%= contexto %>/CatalogoServlet" class="btn">
                    Explorar veículos →
                </a>

            </div>

        </section>

        <!-- SOBRE NÓS -->

        <section class="destaques" id="sobre">

            <div class="tag">Conheça nossa empresa</div>

            <h2>
                Mais que carros,
                <span>novas conquistas.</span>
            </h2>

            <p>
                Na Vértice Motors, acreditamos que escolher um veículo
                é escolher uma nova experiência. Nosso objetivo é oferecer
                uma jornada de compra clara, segura e transparente,
                ajudando cada cliente a encontrar o automóvel ideal.
            </p>

            <div class="sobre-grid">

                <article class="sobre-card">
                    <div class="numero">01</div>
                    <h3>Qualidade</h3>
                    <p>
                        Valorizamos veículos que atendam às expectativas
                        de quem procura qualidade e satisfação.
                    </p>
                </article>

                <article class="sobre-card">
                    <div class="numero">02</div>
                    <h3>Transparência</h3>
                    <p>
                        Acreditamos em informações claras para que
                        você tome decisões com confiança.
                    </p>
                </article>

                <article class="sobre-card">
                    <div class="numero">03</div>
                    <h3>Experiência</h3>
                    <p>
                        Queremos tornar sua busca pelo próximo veículo
                        simples, agradável e especial.
                    </p>
                </article>

            </div>

        </section>

        <!-- CONTATO -->

        <section class="section" id="contato">

            <div class="section-title">

                <div class="tag">Estamos à disposição</div>

                <h2>
                    Conheça a
                    <span>Vértice Motors.</span>
                </h2>

                <p>
                    Seu próximo veículo pode estar aqui.
                    Explore nosso estoque ou entre em contato com nossa equipe.
                </p>

            </div>

            <div class="contato-box">

                <p>
                    Está procurando um modelo específico ou quer saber
                    mais sobre algum veículo? Nossa equipe está pronta
                    para ajudar você.
                </p>

                <a href="<%= contexto %>/CatalogoServlet" class="btn">
                    Conhecer nosso estoque →
                </a>

            </div>

        </section>

    </main>

    <!-- RODAPÉ -->

    <footer>
        <p>
            © 2026 Vértice Motors. Todos os direitos reservados.
        </p>
    </footer>

</body>
</html>
