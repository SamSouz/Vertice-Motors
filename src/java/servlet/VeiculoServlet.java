
package servlet;

import dao.VeiculoDAO;
import dao.MarcaDAO;
import model.Veiculo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

@WebServlet(name = "VeiculoServlet", urlPatterns = {"/VeiculoServlet"})
@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 6 * 1024 * 1024
)
public class VeiculoServlet extends HttpServlet {

    private final VeiculoDAO dao = new VeiculoDAO();
    private final MarcaDAO marcaDAO = new MarcaDAO();

    private static final Path PASTA_IMAGENS =
            Paths.get(System.getenv().getOrDefault("VERTICE_UPLOAD_DIR", "VerticeMotorsUploads"), "veiculos").toAbsolutePath().normalize();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String editarId = request.getParameter("editar");

            Veiculo edicao = null;
            List<Veiculo> veiculos;

            if (editarId != null && !editarId.isEmpty()) {

                int id = Integer.parseInt(editarId);
                edicao = dao.buscarPorId(id);

                if (edicao == null) {
                    response.sendError(404, "Veículo não encontrado.");
                    return;
                }

                veiculos = dao.listarTodos();

            } else {

                String marcaTexto = request.getParameter("idMarca");
                String modelo = request.getParameter("modelo");
                String precoMinTexto = request.getParameter("precoMin");
                String precoMaxTexto = request.getParameter("precoMax");
                String combustivel = request.getParameter("combustivel");
                String status = request.getParameter("status");

                Integer idMarca = null;

                if (marcaTexto != null && !marcaTexto.trim().isEmpty()) {
                    idMarca = Integer.parseInt(marcaTexto);
                }

                Double precoMin = converterDecimal(precoMinTexto);
                Double precoMax = converterDecimal(precoMaxTexto);

                if ((precoMin != null && precoMin < 0)
                        || (precoMax != null && precoMax < 0)) {
                    throw new IllegalArgumentException(
                            "Os preços não podem ser negativos."
                    );
                }

                if (precoMin != null && precoMax != null
                        && precoMin > precoMax) {
                    throw new IllegalArgumentException(
                            "O preço mínimo não pode ser maior que o máximo."
                    );
                }

                boolean possuiFiltro =
                        idMarca != null
                        || (modelo != null && !modelo.trim().isEmpty())
                        || precoMin != null
                        || precoMax != null
                        || (combustivel != null && !combustivel.isEmpty())
                        || (status != null && !status.isEmpty());

                if (possuiFiltro) {
                    veiculos = dao.buscarComFiltros(
                            idMarca, modelo, precoMin,
                            precoMax, combustivel, status
                    );
                } else {
                    veiculos = dao.listarTodos();
                }

                request.setAttribute("filtroIdMarca",
                        marcaTexto == null ? "" : marcaTexto);
                request.setAttribute("filtroModelo",
                        modelo == null ? "" : modelo);
                request.setAttribute("filtroPrecoMin",
                        precoMinTexto == null ? "" : precoMinTexto);
                request.setAttribute("filtroPrecoMax",
                        precoMaxTexto == null ? "" : precoMaxTexto);
                request.setAttribute("filtroCombustivel",
                        combustivel == null ? "" : combustivel);
                request.setAttribute("filtroStatus",
                        status == null ? "" : status);
            }

            request.setAttribute("veiculos", veiculos);
            request.setAttribute("marcas", marcaDAO.listarTodas());
            request.setAttribute("veiculoEdicao", edicao);

            request.getRequestDispatcher("/admin/veiculos.jsp")
                    .forward(request, response);

        } catch (SQLException | IllegalArgumentException e) {
            throw new ServletException(
                    "Erro ao carregar veículos.", e
            );
        }
    }

    private Double converterDecimal(String valor) {

        if (valor == null || valor.trim().isEmpty()) {
            return null;
        }

        return Double.parseDouble(
                valor.trim().replace(",", ".")
        );
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String acao = request.getParameter("acao");

        try {

            if ("cadastrar".equals(acao)) {

                Veiculo veiculo = obterVeiculo(request);

                String imagemLocal = salvarImagem(request);
                String imagemExterna = obterImagemExterna(request);

                if (imagemLocal != null) {
                    veiculo.setImagemUrl(imagemLocal);
                } else {
                    veiculo.setImagemUrl(imagemExterna);
                }

                dao.cadastrar(veiculo);

            } else if ("atualizar".equals(acao)) {

                int id = Integer.parseInt(
                        request.getParameter("idVeiculo")
                );

                Veiculo existente = dao.buscarPorId(id);

                if (existente == null) {
                    response.sendError(404, "Veículo não encontrado.");
                    return;
                }

                Veiculo veiculo = obterVeiculo(request);
                veiculo.setIdVeiculo(id);

                // Mantém a imagem atual caso nenhuma nova seja escolhida.
                veiculo.setImagemUrl(existente.getImagemUrl());

                String imagemLocal = salvarImagem(request);
                String imagemExterna = obterImagemExterna(request);

                // Upload manual tem prioridade.
                if (imagemLocal != null) {
                    veiculo.setImagemUrl(imagemLocal);
                } else if (imagemExterna != null) {
                    veiculo.setImagemUrl(imagemExterna);
                }

                dao.atualizar(veiculo);

            } else if ("excluir".equals(acao)) {

                int id = Integer.parseInt(
                        request.getParameter("idVeiculo")
                );

                dao.excluir(id);

            } else {

                response.sendError(400, "Ação inválida.");
                return;
            }

            response.sendRedirect(
                    request.getContextPath() + "/VeiculoServlet"
            );

        } catch (SQLException | IllegalArgumentException e) {
            throw new ServletException(
                    "Erro ao executar operação.", e
            );
        }
    }

    // Recebe e valida a URL externa escolhida no painel.
    private String obterImagemExterna(HttpServletRequest request) {

        String url = request.getParameter("imagemExterna");

        if (url == null || url.trim().isEmpty()) {
            return null;
        }

        url = url.trim();

        if (url.length() > 1000) {
            throw new IllegalArgumentException(
                    "O endereço da imagem é muito longo."
            );
        }

        try {
            URI uri = URI.create(url);

            boolean urlPermitida =
                    "https".equalsIgnoreCase(uri.getScheme())
                    && "upload.wikimedia.org".equalsIgnoreCase(uri.getHost())
                    && uri.getUserInfo() == null
                    && uri.getPort() == -1;

            if (!urlPermitida) {
                throw new IllegalArgumentException(
                        "Endereço de imagem não permitido."
                );
            }

            return url;

        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException(
                    "URL de imagem externa inválida ou não permitida."
            );
        }
    }

    // Salva imagens enviadas manualmente.
    private String salvarImagem(HttpServletRequest request)
            throws IOException, ServletException {

        Part arquivo = request.getPart("imagem");

        if (arquivo == null || arquivo.getSize() == 0) {
            return null;
        }

        if (arquivo.getSize() > 5 * 1024 * 1024) {
            throw new ServletException(
                    "A imagem deve ter no máximo 5 MB."
            );
        }

        String nomeOriginal = arquivo.getSubmittedFileName();

        if (nomeOriginal == null || nomeOriginal.trim().isEmpty()) {
            throw new ServletException("Nome de imagem inválido.");
        }

        String extensao = "";
        int ponto = nomeOriginal.lastIndexOf('.');

        if (ponto >= 0) {
            extensao = nomeOriginal.substring(ponto)
                    .toLowerCase(Locale.ROOT);
        }

        if (!extensao.equals(".jpg")
                && !extensao.equals(".jpeg")
                && !extensao.equals(".png")
                && !extensao.equals(".webp")) {
            throw new ServletException(
                    "Formato inválido. Utilize JPG, JPEG, PNG ou WEBP."
            );
        }

        Files.createDirectories(PASTA_IMAGENS);

        String novoNome = UUID.randomUUID().toString() + extensao;
        Path destino = PASTA_IMAGENS.resolve(novoNome);

        try (InputStream entrada = arquivo.getInputStream()) {
            Files.copy(entrada, destino);
        }

        return "veiculos/" + novoNome;
    }

    private Veiculo obterVeiculo(HttpServletRequest request) {

        Veiculo veiculo = new Veiculo();

        veiculo.setIdMarca(
                Integer.parseInt(request.getParameter("idMarca"))
        );

        veiculo.setModelo(request.getParameter("modelo"));
        veiculo.setVersao(request.getParameter("versao"));

        veiculo.setAnoFabricacao(
                Integer.parseInt(request.getParameter("anoFabricacao"))
        );

        veiculo.setAnoModelo(
                Integer.parseInt(request.getParameter("anoModelo"))
        );

        veiculo.setPreco(
                Double.parseDouble(
                        request.getParameter("preco").replace(",", ".")
                )
        );

        veiculo.setQuilometragem(
                Double.parseDouble(
                        request.getParameter("quilometragem").replace(",", ".")
                )
        );

        veiculo.setCombustivel(request.getParameter("combustivel"));
        veiculo.setCambio(request.getParameter("cambio"));
        veiculo.setCor(request.getParameter("cor"));
        veiculo.setStatusEstoque(request.getParameter("statusEstoque"));
        veiculo.setDescricao(request.getParameter("descricao"));

        return veiculo;
    }
}
