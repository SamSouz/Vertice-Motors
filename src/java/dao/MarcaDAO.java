
package dao;

import connection.Conexao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.LinkedHashMap;
import java.util.Map;

public class MarcaDAO {

    public Map<Integer, String> listarTodas() throws SQLException {

        Map<Integer, String> marcas = new LinkedHashMap<>();

        String sql = "SELECT id_marca, nome FROM marcas ORDER BY nome";

        try (Connection conexao = Conexao.conectar();
             PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                marcas.put(
                    rs.getInt("id_marca"),
                    rs.getString("nome")
                );
            }
        }

        return marcas;
    }
}
