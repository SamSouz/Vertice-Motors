
package servlet;

import dao.VeiculoDAO;
import model.Veiculo;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CatalogoServlet")
public class CatalogoServlet extends HttpServlet {

    private final VeiculoDAO veiculoDAO = new VeiculoDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String marca = request.getParameter("marca");
            String modelo = request.getParameter("modelo");
            String combustivel = request.getParameter("combustivel");

            Double precoMin = converterPreco(
                    request.getParameter("precoMin"));

            Double precoMax = converterPreco(
                    request.getParameter("precoMax"));

            if (precoMin != null && precoMin < 0
                    || precoMax != null && precoMax < 0) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Os preços não podem ser negativos.");
                return;
            }

            if (precoMin != null && precoMax != null
                    && precoMin > precoMax) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "O preço mínimo não pode ser maior que o máximo.");
                return;
            }

            List<Veiculo> veiculos =
                    veiculoDAO.buscarDisponiveisComFiltros(
                            marca,
                            modelo,
                            precoMin,
                            precoMax,
                            combustivel
                    );

            request.setAttribute("veiculos", veiculos);

            // Mantém os valores selecionados no formulário
            request.setAttribute("filtroMarca", marca);
            request.setAttribute("filtroModelo", modelo);
            request.setAttribute("filtroCombustivel", combustivel);
            request.setAttribute("filtroPrecoMin",
                    request.getParameter("precoMin"));
            request.setAttribute("filtroPrecoMax",
                    request.getParameter("precoMax"));

            request.getRequestDispatcher("/catalogo.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Informe valores numéricos válidos para os preços.");

        } catch (SQLException e) {

            throw new ServletException(
                    "Erro ao carregar o catálogo de veículos.", e);
        }
    }

    private Double converterPreco(String valor) {

        if (valor == null || valor.trim().isEmpty()) {
            return null;
        }

        return Double.valueOf(valor.trim().replace(",", "."));
    }
}
