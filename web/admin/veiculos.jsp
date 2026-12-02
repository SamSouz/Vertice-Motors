
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.Locale" %>
<%@ page import="model.Veiculo" %>

<%
    List<Veiculo> veiculos =
        (List<Veiculo>) request.getAttribute("veiculos");

    Map<Integer, String> marcas =
        (Map<Integer, String>) request.getAttribute("marcas");

    Veiculo edicao =
        (Veiculo) request.getAttribute("veiculoEdicao");

    if (veiculos == null) {
        veiculos = new java.util.ArrayList<>();
    }

    if (marcas == null) {
        marcas = new java.util.LinkedHashMap<>();
    }

    String filtroIdMarca =
        (String) request.getAttribute("filtroIdMarca");
    String filtroModelo =
        (String) request.getAttribute("filtroModelo");
    String filtroPrecoMin =
        (String) request.getAttribute("filtroPrecoMin");
    String filtroPrecoMax =
        (String) request.getAttribute("filtroPrecoMax");
    String filtroCombustivel =
        (String) request.getAttribute("filtroCombustivel");
    String filtroStatus =
        (String) request.getAttribute("filtroStatus");

    if (filtroIdMarca == null) filtroIdMarca = "";
    if (filtroModelo == null) filtroModelo = "";
    if (filtroPrecoMin == null) filtroPrecoMin = "";
    if (filtroPrecoMax == null) filtroPrecoMax = "";
    if (filtroCombustivel == null) filtroCombustivel = "";
    if (filtroStatus == null) filtroStatus = "";

    java.text.NumberFormat moeda =
        java.text.NumberFormat.getCurrencyInstance(
            new Locale("pt", "BR")
        );

    java.text.DecimalFormat kmFormat =
        new java.text.DecimalFormat("#,##0.0");

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Vértice Motors | Gerenciamento</title>

    <meta name="description"
          content="Painel administrativo da Vértice Motors.">

    <link rel="stylesheet"
          href="<%= contexto %>/css/style.css">

    <style>
        * {
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background: #111315;
            color: #f5f5f5;
        }

        .container {
            width: calc(100% - 40px);
            max-width: 1350px;
            margin: 0 auto;
            padding: 30px 0;
        }

        /* CABEÇALHO */

        .site-header {
            width: 100%;
            min-height: 95px;
            background: #191b1e;
            border-bottom: 2px solid #d4ad62;
            padding: 15px max(25px, calc((100% - 1350px) / 2));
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

        .site-header nav a:hover {
            color: #d4ad62;
        }

        .site-header nav a.active {
            color: #d4ad62;
        }

        /* ÁREA DA CONTA NO CABEÇALHO */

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

        .header-account .admin-link {
            color: #111;
            background: #d4ad62;
            padding: 11px 16px;
            border-radius: 5px;
            font-size: 13px;
            font-weight: 700;
        }

        .header-account .logout-link {
            color: #ddd;
            font-size: 13px;
        }

        /* TÍTULO DO PAINEL */

        .painel-titulo {
            margin-bottom: 25px;
        }

        .painel-titulo h1 {
            color: #d4ad62;
            font-size: 28px;
            margin: 0 0 8px;
        }

        .painel-titulo p {
            color: #a7a7a7;
            margin: 0;
            font-size: 14px;
        }

        /* CARDS */

        .card {
            background: #191b1e;
            border: 1px solid #303338;
            padding: 28px;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 5px 18px rgba(0,0,0,.18);
        }

        h2 {
            color: #d4ad62;
            font-size: 20px;
            margin: 0 0 24px;
        }

        /* FORMULÁRIOS */

        .form-grid,
        .filtros-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 20px;
        }

        .campo {
            display: flex;
            flex-direction: column;
            gap: 9px;
            min-width: 0;
        }

        label {
            color: #d4ad62;
            font-weight: bold;
            font-size: 13px;
        }

        input,
        select {
            width: 100%;
            padding: 13px;
            border: 1px solid #383c41;
            border-radius: 6px;
            font-size: 14px;
            background: #222529;
            color: #f5f5f5;
            outline: none;
        }

        input:focus,
        select:focus {
            border-color: #d4ad62;
            box-shadow: 0 0 0 2px rgba(212,173,98,.12);
        }

        input[type="file"] {
            padding: 9px;
        }

        input[type="file"]::file-selector-button {
            background: #d4ad62;
            color: #111315;
            border: none;
            padding: 8px 12px;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
            font-weight: bold;
        }

        /* BOTÕES */

        button,
        .btn {
            cursor: pointer;
            border: none;
            padding: 12px 19px;
            border-radius: 5px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
            font-size: 13px;
            transition: .2s;
        }

        .btn-principal,
        .btn-pesquisar {
            background: #d4ad62;
            color: #111315;
        }

        .btn-principal:hover,
        .btn-pesquisar:hover {
            background: #e5c17d;
            transform: translateY(-1px);
        }

        .btn-principal {
            margin-top: 24px;
        }

        .btn-limpar,
        .btn-cancelar {
            background: #303338;
            color: #f5f5f5;
        }

        .btn-limpar:hover,
        .btn-cancelar:hover {
            background: #41464c;
        }

        .btn-cancelar {
            margin-top: 24px;
        }

        .btn-editar {
            background: #d4ad62;
            color: #111315;
        }

        .btn-editar:hover {
            background: #e5c17d;
        }

        .btn-excluir {
            background: #9e3939;
            color: white;
        }

        .btn-excluir:hover {
            background: #c44747;
        }

        /* FILTROS */

        .acoes-filtro {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        /* TABELA */

        .tabela {
            overflow-x: auto;
            border: 1px solid #303338;
            border-radius: 7px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 950px;
        }

        th,
        td {
            padding: 15px;
            border-bottom: 1px solid #303338;
            text-align: left;
            font-size: 13px;
        }

        th {
            background: #222529;
            color: #d4ad62;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: .5px;
        }

        td {
            color: #e2e2e2;
        }

        tr:hover td {
            background: #222529;
        }

        .acoes {
            display: flex;
            gap: 8px;
            align-items: center;
        }

        .acoes form {
            margin: 0;
        }

        /* AVISOS E IMAGENS */

        .aviso {
            background: rgba(212,173,98,.10);
            border: 1px solid rgba(212,173,98,.35);
            color: #e5c17d;
            padding: 14px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .resultado {
            color: #a7a7a7;
            margin-bottom: 18px;
        }

        .imagem-atual {
            width: 180px;
            max-width: 100%;
            border-radius: 8px;
            border: 1px solid #d4ad62;
            margin-top: 5px;
        }

        .ajuda-imagem {
            color: #a7a7a7;
            font-size: 12px;
            margin: 0;
        }

        small {
            color: #a7a7a7;
        }

        /* RODAPÉ */

        .site-footer {
            text-align: center;
            padding: 25px 15px;
            margin-top: 10px;
            border-top: 1px solid #303338;
            color: #a7a7a7;
            font-size: 13px;
        }

        .site-footer p {
            margin: 0;
        }

        /* RESPONSIVIDADE */

        @media (max-width: 850px) {
            .form-grid,
            .filtros-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .site-header {
                justify-content: center;
            }
        }

        @media (max-width: 600px) {
            .container {
                width: calc(100% - 20px);
                padding: 20px 0;
            }

            .card {
                padding: 18px;
            }

            .form-grid,
            .filtros-grid {
                grid-template-columns: 1fr;
            }

            .acoes-filtro {
                flex-wrap: wrap;
            }

            .site-header {
                padding: 20px;
            }

            .site-header .logo img {
                margin: 0 auto;
            }

            .site-header nav {
                gap: 15px;
            }

            .painel-titulo h1 {
                font-size: 23px;
            }
        }
    </style>
</head>

<body>

    <!-- CABEÇALHO COMPARTILHADO -->

    <jsp:include page="/includes/cabecalho.jsp" />

    <div class="container">

        <!-- TÍTULO -->

        <div class="painel-titulo">
            <h1>Gerenciamento de veículos</h1>
            <p>Administre o estoque da Vértice Motors.</p>
        </div>

        <!-- CADASTRO E EDIÇÃO -->

        <section class="card">

            <h2>
                <%= edicao == null ? "Cadastrar veículo" : "Editar veículo" %>
            </h2>

            <% if (edicao != null) { %>

                <div class="aviso">
                    Editando o veículo ID
                    <strong><%= edicao.getIdVeiculo() %></strong>.
                </div>

            <% } %>

            <form action="<%= contexto %>/VeiculoServlet"
                  method="POST"
                  enctype="multipart/form-data">

                <input type="hidden" name="acao"
                       value="<%= edicao == null ? "cadastrar" : "atualizar" %>">

                <% if (edicao != null) { %>

                    <input type="hidden" name="idVeiculo"
                           value="<%= edicao.getIdVeiculo() %>">

                <% } %>

                <div class="form-grid">

                    <div class="campo">
                        <label>Marca</label>

                        <select name="idMarca" required>
                            <option value="">Selecione a marca</option>

                            <% for (Map.Entry<Integer, String> marca : marcas.entrySet()) { %>

                                <option value="<%= marca.getKey() %>"
                                    <%= edicao != null && edicao.getIdMarca() == marca.getKey() ? "selected" : "" %>>
                                    <%= marca.getValue() %>
                                </option>

                            <% } %>

                        </select>
                    </div>

                    <div class="campo">
                        <label>Modelo</label>

                        <input type="text"
                               name="modelo"
                               value="<%= edicao == null ? "" : edicao.getModelo() %>"
                               required>
                    </div>

                    <div class="campo">
                        <label>Versão</label>

                        <input type="text"
                               name="versao"
                               value="<%= edicao == null ? "" : edicao.getVersao() %>"
                               required>
                    </div>

                    <div class="campo">
                        <label>Ano de fabricação</label>

                        <input type="number"
                               name="anoFabricacao"
                               value="<%= edicao == null ? "" : edicao.getAnoFabricacao() %>"
                               min="1900"
                               required>
                    </div>

                    <div class="campo">
                        <label>Ano do modelo</label>

                        <input type="number"
                               name="anoModelo"
                               value="<%= edicao == null ? "" : edicao.getAnoModelo() %>"
                               min="1900"
                               required>
                    </div>

                    <div class="campo">
                        <label>Preço (R$)</label>

                        <input type="number"
                               name="preco"
                               value="<%= edicao == null ? "" : edicao.getPreco() %>"
                               step="0.01"
                               min="0"
                               required>
                    </div>

                    <div class="campo">
                        <label>Quilometragem (km)</label>

                        <input type="number"
                               name="quilometragem"
                               value="<%= edicao == null ? "" : edicao.getQuilometragem() %>"
                               step="0.1"
                               min="0"
                               required>
                    </div>

                    <div class="campo">
                        <label>Combustível</label>

                        <select name="combustivel" required>
                            <option value="">Selecione</option>

                            <option value="Flex" <%= edicao != null && "Flex".equals(edicao.getCombustivel()) ? "selected" : "" %>>Flex</option>
                            <option value="Gasolina" <%= edicao != null && "Gasolina".equals(edicao.getCombustivel()) ? "selected" : "" %>>Gasolina</option>
                            <option value="Etanol" <%= edicao != null && "Etanol".equals(edicao.getCombustivel()) ? "selected" : "" %>>Etanol</option>
                            <option value="Diesel" <%= edicao != null && "Diesel".equals(edicao.getCombustivel()) ? "selected" : "" %>>Diesel</option>
                            <option value="Híbrido" <%= edicao != null && "Híbrido".equals(edicao.getCombustivel()) ? "selected" : "" %>>Híbrido</option>
                            <option value="Elétrico" <%= edicao != null && "Elétrico".equals(edicao.getCombustivel()) ? "selected" : "" %>>Elétrico</option>
                        </select>
                    </div>

                    <div class="campo">
                        <label>Câmbio</label>

                        <select name="cambio" required>
                            <option value="">Selecione</option>

                            <option value="Manual" <%= edicao != null && "Manual".equals(edicao.getCambio()) ? "selected" : "" %>>Manual</option>
                            <option value="Automático" <%= edicao != null && "Automático".equals(edicao.getCambio()) ? "selected" : "" %>>Automático</option>
                            <option value="CVT" <%= edicao != null && "CVT".equals(edicao.getCambio()) ? "selected" : "" %>>CVT</option>
                        </select>
                    </div>

                    <div class="campo">
                        <label>Cor</label>

                        <select name="cor" required>
                            <option value="">Selecione</option>

                            <option value="Branco" <%= edicao != null && "Branco".equals(edicao.getCor()) ? "selected" : "" %>>Branco</option>
                            <option value="Preto" <%= edicao != null && "Preto".equals(edicao.getCor()) ? "selected" : "" %>>Preto</option>
                            <option value="Prata" <%= edicao != null && "Prata".equals(edicao.getCor()) ? "selected" : "" %>>Prata</option>
                            <option value="Cinza" <%= edicao != null && "Cinza".equals(edicao.getCor()) ? "selected" : "" %>>Cinza</option>
                            <option value="Vermelho" <%= edicao != null && "Vermelho".equals(edicao.getCor()) ? "selected" : "" %>>Vermelho</option>
                            <option value="Azul" <%= edicao != null && "Azul".equals(edicao.getCor()) ? "selected" : "" %>>Azul</option>
                            <option value="Verde" <%= edicao != null && "Verde".equals(edicao.getCor()) ? "selected" : "" %>>Verde</option>
                            <option value="Outra" <%= edicao != null && "Outra".equals(edicao.getCor()) ? "selected" : "" %>>Outra</option>
                        </select>
                    </div>

                    <div class="campo">
                        <label>Status do estoque</label>

                        <select name="statusEstoque" required>
                            <option value="">Selecione</option>

                            <option value="DISPONIVEL"
                                <%= edicao != null && "DISPONIVEL".equalsIgnoreCase(edicao.getStatusEstoque()) ? "selected" : "" %>>
                                Disponível
                            </option>

                            <option value="RESERVADO"
                                <%= edicao != null && "RESERVADO".equalsIgnoreCase(edicao.getStatusEstoque()) ? "selected" : "" %>>
                                Reservado
                            </option>

                            <option value="VENDIDO"
                                <%= edicao != null && "VENDIDO".equalsIgnoreCase(edicao.getStatusEstoque()) ? "selected" : "" %>>
                                Vendido
                            </option>

                            <option value="INATIVO"
                                <%= edicao != null && "INATIVO".equalsIgnoreCase(edicao.getStatusEstoque()) ? "selected" : "" %>>
                                Inativo
                            </option>
                        </select>
                    </div>

                    <div class="campo">
                        <label>Descrição</label>

                        <input type="text"
                               name="descricao"
                               value="<%= edicao == null || edicao.getDescricao() == null ? "" : edicao.getDescricao() %>">
                    </div>

                    <div class="campo">
                        <label>Foto do veículo</label>

                        <input type="file"
                               name="imagem"
                               accept="image/png,image/jpeg,image/webp">

                        <p class="ajuda-imagem">
                            Formatos aceitos: JPG, PNG e WEBP. Máximo de 5 MB.
                        </p>
                    </div>

                    <% if (edicao != null
                            && edicao.getImagemUrl() != null
                            && !edicao.getImagemUrl().isEmpty()) { %>

                        <div class="campo">
                            <label>Imagem atual</label>

                            <img
                                src="<%= contexto %>/imagens/<%= edicao.getImagemUrl() %>"
                                alt="Imagem do veículo"
                                class="imagem-atual">
                        </div>

                    <% } %>

                </div>

                <button type="submit" class="btn-principal">
                    <%= edicao == null ? "Cadastrar veículo" : "Salvar alterações" %>
                </button>

                <% if (edicao != null) { %>

                    <a href="<%= contexto %>/VeiculoServlet"
                       class="btn btn-cancelar">
                        Cancelar edição
                    </a>

                <% } %>

            </form>

        </section>

        <!-- FILTROS -->

        <section class="card">

            <h2>Pesquisar veículos</h2>

            <form action="<%= contexto %>/VeiculoServlet"
                  method="GET">

                <div class="filtros-grid">

                    <div class="campo">
                        <label>Marca</label>

                        <select name="idMarca">
                            <option value="">Todas as marcas</option>

                            <% for (Map.Entry<Integer, String> marca : marcas.entrySet()) { %>

                                <option value="<%= marca.getKey() %>"
                                    <%= String.valueOf(marca.getKey()).equals(filtroIdMarca) ? "selected" : "" %>>
                                    <%= marca.getValue() %>
                                </option>

                            <% } %>

                        </select>
                    </div>

                    <div class="campo">
                        <label>Modelo</label>

                        <input type="text"
                               name="modelo"
                               value="<%= filtroModelo %>"
                               placeholder="Digite o modelo">
                    </div>

                    <div class="campo">
                        <label>Combustível</label>

                        <select name="combustivel">
                            <option value="">Todos</option>

                            <option value="Flex" <%= "Flex".equals(filtroCombustivel) ? "selected" : "" %>>Flex</option>
                            <option value="Gasolina" <%= "Gasolina".equals(filtroCombustivel) ? "selected" : "" %>>Gasolina</option>
                            <option value="Etanol" <%= "Etanol".equals(filtroCombustivel) ? "selected" : "" %>>Etanol</option>
                            <option value="Diesel" <%= "Diesel".equals(filtroCombustivel) ? "selected" : "" %>>Diesel</option>
                            <option value="Híbrido" <%= "Híbrido".equals(filtroCombustivel) ? "selected" : "" %>>Híbrido</option>
                            <option value="Elétrico" <%= "Elétrico".equals(filtroCombustivel) ? "selected" : "" %>>Elétrico</option>
                        </select>
                    </div>

                    <div class="campo">
                        <label>Preço mínimo (R$)</label>

                        <input type="number"
                               name="precoMin"
                               step="0.01"
                               min="0"
                               value="<%= filtroPrecoMin %>"
                               placeholder="Ex.: 50000">
                    </div>

                    <div class="campo">
                        <label>Preço máximo (R$)</label>

                        <input type="number"
                               name="precoMax"
                               step="0.01"
                               min="0"
                               value="<%= filtroPrecoMax %>"
                               placeholder="Ex.: 150000">
                    </div>

                    <div class="campo">
                        <label>Status</label>

                        <select name="status">
                            <option value="">Todos</option>

                            <option value="DISPONIVEL"
                                <%= "DISPONIVEL".equalsIgnoreCase(filtroStatus) ? "selected" : "" %>>
                                Disponível
                            </option>

                            <option value="RESERVADO"
                                <%= "RESERVADO".equalsIgnoreCase(filtroStatus) ? "selected" : "" %>>
                                Reservado
                            </option>

                            <option value="VENDIDO"
                                <%= "VENDIDO".equalsIgnoreCase(filtroStatus) ? "selected" : "" %>>
                                Vendido
                            </option>

                            <option value="INATIVO"
                                <%= "INATIVO".equalsIgnoreCase(filtroStatus) ? "selected" : "" %>>
                                Inativo
                            </option>
                        </select>
                    </div>

                </div>

                <div class="acoes-filtro" style="margin-top: 20px;">

                    <button type="submit" class="btn-pesquisar">
                        Pesquisar
                    </button>

                    <a href="<%= contexto %>/VeiculoServlet"
                       class="btn btn-limpar">
                        Limpar filtros
                    </a>

                </div>

            </form>

        </section>

        <!-- RESULTADOS -->

        <section class="card">

            <h2>Veículos cadastrados</h2>

            <p class="resultado">
                <strong><%= veiculos.size() %></strong>
                veículo(s) encontrado(s).
            </p>

            <div class="tabela">

                <table>

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Veículo</th>
                            <th>Marca</th>
                            <th>Ano</th>
                            <th>Preço</th>
                            <th>Quilometragem</th>
                            <th>Status</th>
                            <th>Ações</th>
                        </tr>
                    </thead>

                    <tbody>

                    <% if (veiculos.isEmpty()) { %>

                        <tr>
                            <td colspan="8">
                                Nenhum veículo encontrado com esses filtros.
                            </td>
                        </tr>

                    <% } else { %>

                        <% for (Veiculo v : veiculos) { %>

                            <tr>

                                <td><%= v.getIdVeiculo() %></td>

                                <td>
                                    <strong><%= v.getModelo() %></strong><br>
                                    <small><%= v.getVersao() %></small>
                                </td>

                                <td><%= v.getMarca() %></td>

                                <td>
                                    <%= v.getAnoFabricacao() %> /
                                    <%= v.getAnoModelo() %>
                                </td>

                                <td><%= moeda.format(v.getPreco()) %></td>

                                <td>
                                    <%= kmFormat.format(v.getQuilometragem()) %> km
                                </td>

                                <td><%= v.getStatusEstoque() %></td>

                                <td>
                                    <div class="acoes">

                                        <a class="btn btn-editar"
                                           href="<%= contexto %>/VeiculoServlet?editar=<%= v.getIdVeiculo() %>">
                                            Editar
                                        </a>

                                        <form action="<%= contexto %>/VeiculoServlet"
                                              method="POST"
                                              onsubmit="return confirm('Deseja excluir este veículo?');">

                                            <input type="hidden"
                                                   name="acao"
                                                   value="excluir">

                                            <input type="hidden"
                                                   name="idVeiculo"
                                                   value="<%= v.getIdVeiculo() %>">

                                            <button type="submit" class="btn-excluir">
                                                Excluir
                                            </button>

                                        </form>

                                    </div>
                                </td>

                            </tr>

                        <% } %>

                    <% } %>

                    </tbody>

                </table>

            </div>

        </section>

    </div>

    <!-- RODAPÉ -->

    <footer class="site-footer">
        <p>© 2026 Vértice Motors. Todos os direitos reservados.</p>
    </footer>

</body>
</html>
