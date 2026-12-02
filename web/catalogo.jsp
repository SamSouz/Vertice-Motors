
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Veiculo"%>
<%@page import="java.util.Locale"%>

<%
    List<Veiculo> veiculos =
        (List<Veiculo>) request.getAttribute("veiculos");

    int quantidade = veiculos == null ? 0 : veiculos.size();

    request.setAttribute("paginaAtiva", "veiculos");
%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Veículos | Vértice Motors</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">
</head>

<body>

    <jsp:include page="/includes/cabecalho.jsp" />

    <main>

        <section class="section catalog-section" id="estoque">

            <div class="catalog-heading">

                <div>

                    <span class="eyebrow">
                        VÉRTICE MOTORS
                    </span>

                    <h1>
                        Nosso <span>estoque</span>
                    </h1>

                    <p>
                        Confira os veículos disponíveis e encontre
                        seu próximo automóvel.
                    </p>

                </div>

                <div class="stock-counter">

                    <strong><%= quantidade %></strong>

                    <span>veículos disponíveis</span>

                </div>

            </div>

            <% if (veiculos != null && !veiculos.isEmpty()) { %>

                <div class="vehicle-grid">

                    <% for (Veiculo veiculo : veiculos) {

                        String imagem = veiculo.getImagemUrl();

                        boolean possuiImagem =
                            imagem != null && !imagem.trim().isEmpty();

                        boolean imagemExterna =
                            possuiImagem
                            && imagem.startsWith(
                                "https://upload.wikimedia.org/"
                            );

                        String versao = veiculo.getVersao() == null
                            ? ""
                            : veiculo.getVersao();

                        String combustivel = veiculo.getCombustivel() == null
                            ? "Não informado"
                            : veiculo.getCombustivel();

                        String cambio = veiculo.getCambio() == null
                            ? "Não informado"
                            : veiculo.getCambio();

                        String marca = veiculo.getMarca() == null
                            ? ""
                            : veiculo.getMarca();

                        String modelo = veiculo.getModelo() == null
                            ? ""
                            : veiculo.getModelo();

                    %>

                        <a class="vehicle-card"
                           href="<%= request.getContextPath() %>/DetalheVeiculoServlet?id=<%= veiculo.getIdVeiculo() %>"
                           style="text-decoration: none; color: inherit;">

                            <div class="vehicle-image-container">

                                <% if (possuiImagem) { %>

                                    <img
                                        class="vehicle-image"
                                        src="<%= imagemExterna
                                            ? imagem
                                            : request.getContextPath()
                                                + "/imagens/" + imagem %>"
                                        alt="<%= marca %> <%= modelo %>"
                                        loading="lazy">

                                <% } else { %>

                                    <div class="vehicle-image-placeholder">
                                        <span>Imagem não cadastrada</span>
                                    </div>

                                <% } %>

                                <span class="vehicle-status">
                                    Disponível
                                </span>

                            </div>

                            <div class="vehicle-info">

                                <span class="vehicle-brand">
                                    <%= marca %>
                                </span>

                                <h3>
                                    <%= modelo %>
                                </h3>

                                <p class="vehicle-version">
                                    <%= versao %>
                                </p>

                                <div class="vehicle-specs">

                                    <div class="spec-item">
                                        <span>Ano</span>
                                        <strong>
                                            <%= veiculo.getAnoFabricacao() %> /
                                            <%= veiculo.getAnoModelo() %>
                                        </strong>
                                    </div>

                                    <div class="spec-item">
                                        <span>Quilometragem</span>
                                        <strong>
                                            <%= String.format(
                                                new Locale("pt", "BR"),
                                                "%,.0f",
                                                veiculo.getQuilometragem()
                                            ) %> km
                                        </strong>
                                    </div>

                                    <div class="spec-item">
                                        <span>Combustível</span>
                                        <strong>
                                            <%= combustivel %>
                                        </strong>
                                    </div>

                                    <div class="spec-item">
                                        <span>Câmbio</span>
                                        <strong>
                                            <%= cambio %>
                                        </strong>
                                    </div>

                                </div>

                                <div class="vehicle-price-area">

                                    <span class="price-label">
                                        VALOR DO VEÍCULO
                                    </span>

                                    <strong class="vehicle-price">

                                        <%= String.format(
                                            new Locale("pt", "BR"),
                                            "R$ %,.2f",
                                            veiculo.getPreco()
                                        ) %>

                                    </strong>

                                </div>

                            </div>

                        </a>

                    <% } %>

                </div>

            <% } else { %>

                <div class="empty-stock">

                    <h2>Nenhum veículo disponível.</h2>

                    <p>
                        Nosso estoque está sendo atualizado.
                        Volte em breve para conferir as novidades.
                    </p>

                </div>

            <% } %>

        </section>

    </main>

    <footer>

        <p>
            © 2026 Vértice Motors. Todos os direitos reservados.
        </p>

    </footer>

</body>
</html>
