
package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@WebServlet(name = "ImagemServlet", urlPatterns = {"/imagens/*"})
public class ImagemServlet extends HttpServlet {

    // Pasta principal onde ficam armazenadas as imagens.
    private static final Path PASTA_IMAGENS =
            Paths.get(System.getenv().getOrDefault("VERTICE_UPLOAD_DIR", "VerticeMotorsUploads"))
                 .toAbsolutePath()
                 .normalize();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String caminho = request.getPathInfo();

        if (caminho == null || caminho.trim().isEmpty()) {
            response.sendError(404, "Imagem não encontrada.");
            return;
        }

        try {

            // Remove a primeira barra do caminho.
            Path relativo = Paths.get(caminho.substring(1)).normalize();

            // Impede acesso a arquivos fora da pasta permitida.
            if (relativo.isAbsolute() || relativo.startsWith("..")) {
                response.sendError(403, "Acesso não permitido.");
                return;
            }

            // Monta o caminho completo da imagem.
            Path arquivo = PASTA_IMAGENS.resolve(relativo).normalize();

            if (!arquivo.startsWith(PASTA_IMAGENS)
                    || !Files.isRegularFile(arquivo)) {

                response.sendError(404, "Imagem não encontrada.");
                return;
            }

            // Identifica o formato da imagem.
            String tipo = Files.probeContentType(arquivo);

            if (tipo == null || !tipo.startsWith("image/")) {
                response.sendError(415, "Arquivo inválido.");
                return;
            }

            // Envia a imagem para o navegador.
            response.setContentType(tipo);
            response.setContentLengthLong(Files.size(arquivo));

            response.setHeader(
                    "X-Content-Type-Options",
                    "nosniff"
            );

            response.setHeader(
                    "Cache-Control",
                    "public, max-age=86400"
            );

            Files.copy(arquivo, response.getOutputStream());

        } catch (java.nio.file.InvalidPathException e) {

            response.sendError(400, "Caminho inválido.");

        }
    }
}
