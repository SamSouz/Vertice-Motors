
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Veiculo"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.Locale"%>

<%
    Veiculo veiculo = (Veiculo) request.getAttribute("veiculo");

    if (veiculo == null) {
        response.sendRedirect(request.getContextPath() + "/CatalogoServlet");
        return;
    }

    NumberFormat moeda = NumberFormat.getCurrencyInstance(new Locale("pt", "BR"));
    DecimalFormat kmFormatado = new DecimalFormat("#,##0");

    String imagem = veiculo.getImagemUrl();

    String enderecoImagem;

    if (imagem == null || imagem.trim().isEmpty()) {
        enderecoImagem = request.getContextPath() + "/images/logo.png";
    } else {
        enderecoImagem = request.getContextPath() + "/imagens/" + imagem;
    }

    String descricao = veiculo.getDescricao();

    if (descricao == null || descricao.trim().isEmpty()) {
        descricao = "Entre em contato com nossa equipe para conhecer todos os detalhes deste veículo.";
    }

    String marca = veiculo.getMarca() == null ? "" : veiculo.getMarca();
    String modelo = veiculo.getModelo() == null ? "" : veiculo.getModelo();
    String versao = veiculo.getVersao() == null ? "" : veiculo.getVersao();

    String nomeVeiculo = marca + " " + modelo + " " + versao;

    // SUBSTITUA PELO WHATSAPP REAL DA CONCESSIONÁRIA
    String numeroWhatsApp = "5511999999999";

    String mensagem = "Olá! Tenho interesse no veículo "
            + nomeVeiculo + ". Gostaria de mais informações.";

    String mensagemWhatsApp = java.net.URLEncoder.encode(
            mensagem, "UTF-8"
    );

    String linkWhatsApp = "https://wa.me/" + numeroWhatsApp
            + "?text=" + mensagemWhatsApp;

    request.setAttribute("paginaAtiva", "veiculos");
%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><%= marca %> <%= modelo %> | Vértice Motors</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/detalhe-veiculo.css">

</head>

<body>

    <jsp:include page="/includes/cabecalho.jsp" />

    <main class="vehicle-detail">

        <div class="detail-topbar">

            <a href="<%= request.getContextPath() %>/CatalogoServlet"
               class="back-link">

                <span>←</span> VOLTAR AO ESTOQUE

            </a>

            <span class="detail-reference">
                VÉRTICE MOTORS <span>/</span> VEÍCULOS
            </span>

        </div>

        <section class="vehicle-hero">

            <div class="vehicle-hero-image">

                <img
                    src="<%= enderecoImagem %>"
                    alt="<%= marca %> <%= modelo %>"
                    onerror="this.onerror=null;this.src='<%= request.getContextPath() %>/images/logo.png';">

                <div class="image-overlay"></div>

                <span class="image-caption">
                    VÉRTICE MOTORS COLLECTION
                </span>

            </div>

            <div class="vehicle-hero-info">

                <div class="vehicle-eyebrow">

                    <span class="eyebrow-line"></span>

                    <%= marca %>

                </div>

                <h1 class="vehicle-title">
                    <%= modelo %>
                </h1>

                <p class="vehicle-version">
                    <%= versao %>
                </p>

                <div class="availability">

                    <span class="availability-dot"></span>

                    DISPONÍVEL EM ESTOQUE

                </div>

                <div class="hero-divider"></div>

                <span class="price-caption">
                    VALOR DO VEÍCULO
                </span>

                <div class="vehicle-price">
                    <%= moeda.format(veiculo.getPreco()) %>
                </div>

                <p class="price-note">
                    Consulte condições de pagamento com nossa equipe.
                </p>

                <a href="<%= linkWhatsApp %>"
                   target="_blank"
                   rel="noopener noreferrer"
                   class="contact-button">

                    <span>CONSULTAR ESTE VEÍCULO</span>

                    <span class="button-arrow">↗</span>

                </a>

                <p class="contact-note">
                    Atendimento personalizado Vértice Motors
                </p>

            </div>

        </section>

        <section class="vehicle-overview">

            <div class="section-heading">

                <span class="section-kicker">
                    CONHEÇA DE PERTO
                </span>

                <h2>
                    Detalhes que fazem a diferença<span>.</span>
                </h2>

            </div>

            <div class="vehicle-description">

                <p><%= descricao %></p>

            </div>

        </section>

        <section class="vehicle-specifications">

            <div class="section-heading">

                <span class="section-kicker">
                    INFORMAÇÕES DO MODELO
                </span>

                <h2>
                    Ficha técnica<span>.</span>
                </h2>

            </div>

            <div class="specifications-grid">

                <div class="specification-card">
                    <span class="spec-icon">01</span>
                    <span class="spec-label">ANO DE FABRICAÇÃO</span>
                    <strong><%= veiculo.getAnoFabricacao() %></strong>
                </div>

                <div class="specification-card">
                    <span class="spec-icon">02</span>
                    <span class="spec-label">ANO MODELO</span>
                    <strong><%= veiculo.getAnoModelo() %></strong>
                </div>

                <div class="specification-card">
                    <span class="spec-icon">03</span>
                    <span class="spec-label">QUILOMETRAGEM</span>
                    <strong><%= kmFormatado.format(veiculo.getQuilometragem()) %> km</strong>
                </div>

                <div class="specification-card">
                    <span class="spec-icon">04</span>
                    <span class="spec-label">COMBUSTÍVEL</span>
                    <strong><%= veiculo.getCombustivel() %></strong>
                </div>

                <div class="specification-card">
                    <span class="spec-icon">05</span>
                    <span class="spec-label">TRANSMISSÃO</span>
                    <strong><%= veiculo.getCambio() %></strong>
                </div>

                <div class="specification-card">
                    <span class="spec-icon">06</span>
                    <span class="spec-label">COR</span>
                    <strong><%= veiculo.getCor() %></strong>
                </div>

            </div>

        </section>

        <section class="detail-cta">

            <div>

                <span class="section-kicker">
                    SEU PRÓXIMO CARRO ESTÁ AQUI
                </span>

                <h2>
                    Vamos conversar sobre este veículo?
                </h2>

                <p>
                    Nossa equipe está pronta para ajudar você.
                </p>

            </div>

            <a href="<%= linkWhatsApp %>"
               target="_blank"
               rel="noopener noreferrer"
               class="cta-button">

                FALAR COM UM CONSULTOR <span>↗</span>

            </a>

        </section>

    </main>

    <footer class="site-footer">

        <p>
            © <%= java.time.Year.now().getValue() %>
            Vértice Motors. Todos os direitos reservados.
        </p>

    </footer>

</body>

</html>
