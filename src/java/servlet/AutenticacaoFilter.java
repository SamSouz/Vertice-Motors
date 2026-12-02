
package servlet;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter(urlPatterns = {"/*"})
public class AutenticacaoFilter implements Filter {

    @Override
    public void doFilter(
            ServletRequest request,
            ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String caminho = req.getServletPath();
        String contexto = req.getContextPath();

        // Redireciona a página inicial para a tela de acesso.
        if (caminho == null || caminho.isEmpty() || "/".equals(caminho)) {
            res.sendRedirect(contexto + "/acesso.jsp");
            return;
        }

        // Páginas que podem ser abertas sem login.
        boolean acessoPublico =
                "/acesso.jsp".equals(caminho)
                || "/funcionario.jsp".equals(caminho)
                || "/cliente.jsp".equals(caminho)
                || "/ClienteServlet".equals(caminho)
                || "/LoginServlet".equals(caminho)
                || "/LogoutServlet".equals(caminho);

        // Arquivos necessários para exibir as telas de acesso.
        boolean arquivoPublico =
                caminho.startsWith("/css/")
                || caminho.startsWith("/js/")
                || caminho.startsWith("/images/")
                || "/favicon.ico".equals(caminho);

        if (acessoPublico || arquivoPublico) {
            chain.doFilter(request, response);
            return;
        }

        // Verifica se existe uma sessão autenticada.
        HttpSession sessao = req.getSession(false);

        boolean logado = sessao != null
                && sessao.getAttribute("usuarioId") != null
                && sessao.getAttribute("usuarioPerfil") != null;

        if (!logado) {
            res.sendRedirect(contexto + "/acesso.jsp");
            return;
        }

        String perfil = String.valueOf(
                sessao.getAttribute("usuarioPerfil")
        );

        // Somente ADMIN pode acessar o painel administrativo.
        boolean areaAdministrativa =
                "/VeiculoServlet".equals(caminho)
                || caminho.startsWith("/admin/");

        if (areaAdministrativa && !"ADMIN".equalsIgnoreCase(perfil)) {
            res.sendRedirect(contexto + "/CatalogoServlet");
            return;
        }

        chain.doFilter(request, response);
    }
}
