
package servlet;

import dao.VeiculoDAO;
import model.Veiculo;

import java.io.IOException;
import java.sql.SQLException;
import java.text.Normalizer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DetalheVeiculoServlet")
public class DetalheVeiculoServlet extends HttpServlet {

    private final VeiculoDAO veiculoDAO = new VeiculoDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String idParametro = request.getParameter("id");

        if (idParametro == null || idParametro.trim().isEmpty()) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Identificador do veículo não informado."
            );
            return;
        }

        try {

            int idVeiculo = Integer.parseInt(idParametro.trim());

            if (idVeiculo <= 0) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Identificador inválido."
                );
                return;
            }

            Veiculo veiculo = veiculoDAO.buscarPorId(idVeiculo);

            if (veiculo == null) {
                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Veículo não encontrado."
                );
                return;
            }

            // Normaliza o status, removendo acentos e espaços
            String status = veiculo.getStatusEstoque();

            if (status == null) {
                status = "";
            }

            status = Normalizer.normalize(
                    status.trim(),
                    Normalizer.Form.NFD
            ).replaceAll("\\p{M}", "")
             .toUpperCase();

            // Permite somente veículos disponíveis
            if (!"DISPONIVEL".equals(status)) {
                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Este veículo não está disponível."
                );
                return;
            }

            request.setAttribute("veiculo", veiculo);

            request.getRequestDispatcher("/detalhe-veiculo.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Identificador inválido."
            );

        } catch (SQLException e) {

            throw new ServletException(
                    "Erro ao consultar os dados do veículo.",
                    e
            );
        }
    }
}
