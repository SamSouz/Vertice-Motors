
package servlet;

import dao.UsuarioDAO;
import model.Usuario;
import util.SenhaUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Locale;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    private static final int DURACAO_SESSAO = 12 * 60 * 60;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
                request.getContextPath() + "/funcionario.jsp"
        );
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String acao = request.getParameter("acao");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        if (!"entrar".equals(acao)) {
            response.sendError(400, "Ação inválida.");
            return;
        }

        if (email == null || senha == null
                || email.trim().isEmpty() || senha.isEmpty()) {

            request.setAttribute(
                    "erro", "Informe seu e-mail e sua senha."
            );

            mostrarLogin(request, response);
            return;
        }

        email = email.trim().toLowerCase(Locale.ROOT);

        try {

            Usuario usuario = usuarioDAO.buscarPorEmail(email);

            // Funcionário precisa ter perfil ADMIN e estar ativo.
            if (usuario == null
                    || !usuario.isAtivo()
                    || !"ADMIN".equalsIgnoreCase(usuario.getPerfil())
                    || !SenhaUtil.verificarSenha(
                            senha, usuario.getSenhaHash())) {

                request.setAttribute(
                        "erro", "E-mail ou senha inválidos."
                );

                mostrarLogin(request, response);
                return;
            }

            iniciarSessao(request, usuario);

            response.sendRedirect(
                    request.getContextPath() + "/VeiculoServlet"
            );

        } catch (SQLException e) {

            throw new ServletException(
                    "Erro ao processar autenticação.", e
            );
        }
    }

    private void iniciarSessao(
            HttpServletRequest request,
            Usuario usuario) {

        HttpSession sessao = request.getSession(false);

        if (sessao != null) {
            sessao.invalidate();
        }

        sessao = request.getSession(true);

        sessao.setAttribute(
                "usuarioId", usuario.getIdUsuario()
        );

        sessao.setAttribute(
                "usuarioNome", usuario.getNome()
        );

        sessao.setAttribute(
                "usuarioPerfil", usuario.getPerfil()
        );

        sessao.setMaxInactiveInterval(DURACAO_SESSAO);
    }

    private void mostrarLogin(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/funcionario.jsp")
                .forward(request, response);
    }
}
