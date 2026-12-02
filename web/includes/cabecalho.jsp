
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String headerCtx = request.getContextPath();

    Object headerNomeObj = session.getAttribute("usuarioNome");
    Object headerPerfilObj = session.getAttribute("usuarioPerfil");
    Object headerIdObj = session.getAttribute("usuarioId");

    boolean headerLogado = headerIdObj != null;

    String headerNome = headerNomeObj == null
        ? ""
        : headerNomeObj.toString();

    String headerPerfil = headerPerfilObj == null
        ? ""
        : headerPerfilObj.toString();

    boolean headerAdmin = headerLogado
        && "ADMIN".equalsIgnoreCase(headerPerfil);

    String headerPagina = (String) request.getAttribute("paginaAtiva");
%>

<style>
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

    @media (max-width: 900px) {
        .site-header {
            flex-wrap: wrap;
            gap: 15px;
        }

        .header-account {
            width: 100%;
            padding-bottom: 10px;
        }
    }
</style>

<header class="site-header">

    <div class="logo">
        <a href="<%= headerCtx %>/index.jsp">
            <img src="<%= headerCtx %>/images/logo.png"
                 alt="Vértice Motors">
        </a>
    </div>

    <nav>
        <a href="<%= headerCtx %>/index.jsp"
           class="<%= "inicio".equals(headerPagina) ? "active" : "" %>">
            Início
        </a>

        <a href="<%= headerCtx %>/CatalogoServlet"
           class="<%= "veiculos".equals(headerPagina) ? "active" : "" %>">
            Veículos
        </a>

        <a href="<%= headerCtx %>/index.jsp#sobre">
            Sobre nós
        </a>

        <a href="<%= headerCtx %>/index.jsp#contato">
            Contato
        </a>
    </nav>

    <div class="header-account">

        <% if (headerAdmin) { %>

            <a class="admin-link"
               href="<%= headerCtx %>/VeiculoServlet">
                Painel Administrativo
            </a>

        <% } %>

        <% if (headerLogado) { %>

            <span class="user-name">
                Olá, <%= headerNome %>
            </span>

            <a class="logout-link"
               href="<%= headerCtx %>/LogoutServlet">
                Sair
            </a>

        <% } else { %>

            <a class="account-link"
               href="<%= headerCtx %>/acesso.jsp">
                Entrar
            </a>

        <% } %>

    </div>

</header>
