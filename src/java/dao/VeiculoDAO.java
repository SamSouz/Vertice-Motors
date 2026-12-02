
package dao;

import connection.Conexao;
import model.Veiculo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class VeiculoDAO {

    // CADASTRAR VEÍCULO
    public boolean cadastrar(Veiculo veiculo) throws SQLException {

        String sql = "INSERT INTO veiculos "
                + "(id_marca, modelo, versao, ano_fabricacao, "
                + "ano_modelo, preco, quilometragem, combustivel, "
                + "cambio, cor, status_estoque, imagem_url, descricao) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt = conexao.prepareStatement(sql)) {

            preencherStatement(stmt, veiculo);

            return stmt.executeUpdate() > 0;
        }
    }

    // LISTAR TODOS OS VEÍCULOS
    public List<Veiculo> listarTodos() throws SQLException {

        List<Veiculo> veiculos = new ArrayList<>();

        String sql = "SELECT v.*, m.nome AS marca "
                + "FROM veiculos v "
                + "INNER JOIN marcas m ON v.id_marca = m.id_marca "
                + "ORDER BY v.id_veiculo DESC";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                veiculos.add(mapearVeiculo(rs));
            }
        }

        return veiculos;
    }

    // LISTAR VEÍCULOS DISPONÍVEIS PARA O CATÁLOGO
    public List<Veiculo> listarDisponiveis() throws SQLException {

        List<Veiculo> veiculos = new ArrayList<>();

        String sql = "SELECT v.*, m.nome AS marca "
                + "FROM veiculos v "
                + "INNER JOIN marcas m ON v.id_marca = m.id_marca "
                + "WHERE UPPER(v.status_estoque) IN "
                + "('DISPONIVEL', 'DISPONÍVEL') "
                + "ORDER BY v.id_veiculo DESC";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                veiculos.add(mapearVeiculo(rs));
            }
        }

        return veiculos;
    }

    // BUSCAR VEÍCULOS DISPONÍVEIS COM FILTROS DO CATÁLOGO
    public List<Veiculo> buscarDisponiveisComFiltros(
            String marca,
            String modelo,
            Double precoMin,
            Double precoMax,
            String combustivel) throws SQLException {

        List<Veiculo> veiculos = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT v.*, m.nome AS marca "
                + "FROM veiculos v "
                + "INNER JOIN marcas m ON v.id_marca = m.id_marca "
                + "WHERE UPPER(v.status_estoque) "
                + "IN ('DISPONIVEL', 'DISPONÍVEL') "
        );

        List<Object> parametros = new ArrayList<>();

        if (marca != null && !marca.trim().isEmpty()) {
            sql.append("AND m.nome LIKE ? ");
            parametros.add("%" + marca.trim() + "%");
        }

        if (modelo != null && !modelo.trim().isEmpty()) {
            sql.append("AND v.modelo LIKE ? ");
            parametros.add("%" + modelo.trim() + "%");
        }

        if (precoMin != null) {
            sql.append("AND v.preco >= ? ");
            parametros.add(precoMin);
        }

        if (precoMax != null) {
            sql.append("AND v.preco <= ? ");
            parametros.add(precoMax);
        }

        if (combustivel != null && !combustivel.trim().isEmpty()) {
            sql.append("AND v.combustivel LIKE ? ");
            parametros.add("%" + combustivel.trim() + "%");
        }

        sql.append("ORDER BY v.id_veiculo DESC");

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt =
                     conexao.prepareStatement(sql.toString())) {

            for (int i = 0; i < parametros.size(); i++) {
                stmt.setObject(i + 1, parametros.get(i));
            }

            try (ResultSet rs = stmt.executeQuery()) {

                while (rs.next()) {
                    veiculos.add(mapearVeiculo(rs));
                }
            }
        }

        return veiculos;
    }

    // BUSCAR VEÍCULOS COM FILTROS (CONSULTA GERAL)
    public List<Veiculo> buscarComFiltros(
            Integer idMarca,
            String modelo,
            Double precoMin,
            Double precoMax,
            String combustivel,
            String status) throws SQLException {

        List<Veiculo> veiculos = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT v.*, m.nome AS marca "
                + "FROM veiculos v "
                + "INNER JOIN marcas m ON v.id_marca = m.id_marca "
                + "WHERE 1=1 "
        );

        List<Object> parametros = new ArrayList<>();

        if (idMarca != null) {
            sql.append("AND v.id_marca = ? ");
            parametros.add(idMarca);
        }

        if (modelo != null && !modelo.trim().isEmpty()) {
            sql.append("AND v.modelo LIKE ? ");
            parametros.add("%" + modelo.trim() + "%");
        }

        if (precoMin != null) {
            sql.append("AND v.preco >= ? ");
            parametros.add(precoMin);
        }

        if (precoMax != null) {
            sql.append("AND v.preco <= ? ");
            parametros.add(precoMax);
        }

        if (combustivel != null && !combustivel.isEmpty()) {
            sql.append("AND v.combustivel = ? ");
            parametros.add(combustivel);
        }

        if (status != null && !status.isEmpty()) {
            sql.append("AND v.status_estoque = ? ");
            parametros.add(status);
        }

        sql.append("ORDER BY v.id_veiculo DESC");

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt =
                     conexao.prepareStatement(sql.toString())) {

            for (int i = 0; i < parametros.size(); i++) {
                stmt.setObject(i + 1, parametros.get(i));
            }

            try (ResultSet rs = stmt.executeQuery()) {

                while (rs.next()) {
                    veiculos.add(mapearVeiculo(rs));
                }
            }
        }

        return veiculos;
    }

    // BUSCAR VEÍCULO PELO ID
    public Veiculo buscarPorId(int idVeiculo) throws SQLException {

        String sql = "SELECT v.*, m.nome AS marca "
                + "FROM veiculos v "
                + "INNER JOIN marcas m ON v.id_marca = m.id_marca "
                + "WHERE v.id_veiculo = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setInt(1, idVeiculo);

            try (ResultSet rs = stmt.executeQuery()) {

                if (rs.next()) {
                    return mapearVeiculo(rs);
                }
            }
        }

        return null;
    }

    // ATUALIZAR VEÍCULO
    public boolean atualizar(Veiculo veiculo) throws SQLException {

        String sql = "UPDATE veiculos SET "
                + "id_marca = ?, modelo = ?, versao = ?, "
                + "ano_fabricacao = ?, ano_modelo = ?, preco = ?, "
                + "quilometragem = ?, combustivel = ?, cambio = ?, "
                + "cor = ?, status_estoque = ?, imagem_url = ?, "
                + "descricao = ? "
                + "WHERE id_veiculo = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt = conexao.prepareStatement(sql)) {

            preencherStatement(stmt, veiculo);

            stmt.setInt(14, veiculo.getIdVeiculo());

            return stmt.executeUpdate() > 0;
        }
    }

    // EXCLUIR VEÍCULO
    public boolean excluir(int idVeiculo) throws SQLException {

        String sql = "DELETE FROM veiculos WHERE id_veiculo = ?";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setInt(1, idVeiculo);

            return stmt.executeUpdate() > 0;
        }
    }

    // PREENCHER OS PARÂMETROS DO INSERT E UPDATE
    private void preencherStatement(
            PreparedStatement stmt,
            Veiculo veiculo) throws SQLException {

        stmt.setInt(1, veiculo.getIdMarca());
        stmt.setString(2, veiculo.getModelo());
        stmt.setString(3, veiculo.getVersao());
        stmt.setInt(4, veiculo.getAnoFabricacao());
        stmt.setInt(5, veiculo.getAnoModelo());
        stmt.setDouble(6, veiculo.getPreco());
        stmt.setDouble(7, veiculo.getQuilometragem());
        stmt.setString(8, veiculo.getCombustivel());
        stmt.setString(9, veiculo.getCambio());
        stmt.setString(10, veiculo.getCor());
        stmt.setString(11, veiculo.getStatusEstoque());
        stmt.setString(12, veiculo.getImagemUrl());
        stmt.setString(13, veiculo.getDescricao());
    }

    // TRANSFORMAR OS DADOS DO BANCO EM OBJETO VEICULO
    private Veiculo mapearVeiculo(ResultSet rs) throws SQLException {

        Veiculo veiculo = new Veiculo();

        veiculo.setIdVeiculo(rs.getInt("id_veiculo"));
        veiculo.setIdMarca(rs.getInt("id_marca"));
        veiculo.setMarca(rs.getString("marca"));
        veiculo.setModelo(rs.getString("modelo"));
        veiculo.setVersao(rs.getString("versao"));
        veiculo.setAnoFabricacao(rs.getInt("ano_fabricacao"));
        veiculo.setAnoModelo(rs.getInt("ano_modelo"));
        veiculo.setPreco(rs.getDouble("preco"));
        veiculo.setQuilometragem(rs.getDouble("quilometragem"));
        veiculo.setCombustivel(rs.getString("combustivel"));
        veiculo.setCambio(rs.getString("cambio"));
        veiculo.setCor(rs.getString("cor"));
        veiculo.setStatusEstoque(rs.getString("status_estoque"));
        veiculo.setImagemUrl(rs.getString("imagem_url"));
        veiculo.setDescricao(rs.getString("descricao"));

        return veiculo;
    }
}
