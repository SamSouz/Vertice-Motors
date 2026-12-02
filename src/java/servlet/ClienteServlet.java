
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

@WebServlet("/ClienteServlet")
public class ClienteServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sessao = request.getSession(false);

        // Se já estiver logado como cliente, vai direto ao catálogo.
        if (sessao != null
                && "CLIENTE".equals(sessao.getAttribute("usuarioPerfil"))) {

            response.sendRedirect(
                    request.getContextPath() + "/CatalogoServlet");
            return;
        }

        // Abre a tela de cadastro quando solicitado.
        if ("cadastro".equals(request.getParameter("modo"))) {
            request.setAttribute("modoCadastro", true);
        }

        request.getRequestDispatcher("/cliente.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String acao = request.getParameter("acao");

        try {

            if ("entrar".equals(acao)) {
                entrarCliente(request, response);

            } else if ("cadastrar".equals(acao)) {
                cadastrarCliente(request, response);

            } else {
                request.setAttribute("erro", "Ação inválida.");
                mostrarPagina(request, response);
            }

        } catch (SQLException e) {
            throw new ServletException(
                    "Erro ao acessar o banco de dados.", e);
        }
    }

    // LOGIN DO CLIENTE
    private void entrarCliente(
            HttpServletRequest request,
            HttpServletResponse response)
            throws SQLException, IOException, ServletException {

        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        if (email == null || senha == null
                || email.trim().isEmpty() || senha.isEmpty()) {

            request.setAttribute(
                    "erro", "Informe seu e-mail e sua senha.");

            mostrarPagina(request, response);
            return;
        }

        Usuario usuario = usuarioDAO.buscarPorEmail(email.trim());

        if (usuario == null
                || !usuario.isAtivo()
                || !"CLIENTE".equals(usuario.getPerfil())
                || !SenhaUtil.verificarSenha(
                        senha, usuario.getSenhaHash())) {

            request.setAttribute(
                    "erro", "E-mail ou senha inválidos.");

            mostrarPagina(request, response);
            return;
        }

        iniciarSessao(usuario, request);

        response.sendRedirect(
                request.getContextPath() + "/CatalogoServlet");
    }

    // CADASTRO DO CLIENTE
    private void cadastrarCliente(
            HttpServletRequest request,
            HttpServletResponse response)
            throws SQLException, IOException, ServletException {

        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        if (nome == null || email == null || senha == null
                || nome.trim().isEmpty()
                || email.trim().isEmpty()
                || senha.isEmpty()) {

            request.setAttribute(
                    "erro", "Preencha todos os campos.");

            request.setAttribute("modoCadastro", true);

            mostrarPagina(request, response);
            return;
        }

        nome = nome.trim();
        email = email.trim();

        if (senha.length() < 4) {

            request.setAttribute(
                    "erro", "A senha deve ter pelo menos 4 caracteres.");

            request.setAttribute("modoCadastro", true);

            mostrarPagina(request, response);
            return;
        }

        // Verifica se o e-mail já está cadastrado.
        if (usuarioDAO.buscarPorEmail(email) != null) {

            request.setAttribute(
                    "erro", "Este e-mail já está cadastrado.");

            request.setAttribute("modoCadastro", true);

            mostrarPagina(request, response);
            return;
        }

        // Gera o hash da senha antes de salvar.
        String senhaHash = SenhaUtil.gerarHash(senha);

        try {

            usuarioDAO.cadastrarCliente(
                    nome, email, senhaHash);

        } catch (SQLException e) {

            // Trata eventual tentativa de cadastro com e-mail duplicado.
            if ("23000".equals(e.getSQLState())) {

                request.setAttribute(
                        "erro", "Este e-mail já está cadastrado.");

                request.setAttribute("modoCadastro", true);

                mostrarPagina(request, response);
                return;
            }

            throw e;
        }

        // Busca o cliente recém-cadastrado.
        Usuario usuario = usuarioDAO.buscarPorEmail(email);

        if (usuario == null) {

            request.setAttribute(
                    "erro", "Cadastro realizado. Faça seu login.");

            mostrarPagina(request, response);
            return;
        }

        // Entra automaticamente após o cadastro.
        iniciarSessao(usuario, request);

        response.sendRedirect(
                request.getContextPath() + "/CatalogoServlet");
    }

    // CRIA A SESSÃO DO USUÁRIO
    private void iniciarSessao(
            Usuario usuario,
            HttpServletRequest request) {

        HttpSession sessao = request.getSession(true);

        sessao.setAttribute(
                "usuarioId", usuario.getIdUsuario());

        sessao.setAttribute(
                "usuarioNome", usuario.getNome());

        sessao.setAttribute(
                "usuarioPerfil", usuario.getPerfil());

        sessao.setMaxInactiveInterval(12 * 60 * 60);
    }

    // RETORNA À TELA DE LOGIN/CADASTRO
    private void mostrarPagina(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/cliente.jsp")
                .forward(request, response);
    }
}
