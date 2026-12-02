
package dao;

import connection.Conexao;
import model.Usuario;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UsuarioDAO {

    public int contarUsuarios() throws SQLException {
        String sql = "SELECT COUNT(*) FROM usuarios";

        try (Connection conn = Conexao.conectar();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            rs.next();
            return rs.getInt(1);
        }
    }

    public Usuario buscarPorEmail(String email) throws SQLException {
        String sql = "SELECT id_usuario, nome, email, senha_hash, "
                + "perfil, ativo FROM usuarios WHERE email = ?";

        try (Connection conn = Conexao.conectar();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Usuario usuario = new Usuario();

                    usuario.setIdUsuario(rs.getLong("id_usuario"));
                    usuario.setNome(rs.getString("nome"));
                    usuario.setEmail(rs.getString("email"));
                    usuario.setSenhaHash(rs.getString("senha_hash"));
                    usuario.setPerfil(rs.getString("perfil"));
                    usuario.setAtivo(rs.getBoolean("ativo"));

                    return usuario;
                }
            }
        }

        return null;
    }

    public void cadastrarAdministrador(
            String nome, String email, String senhaHash)
            throws SQLException {

        String sql = "INSERT INTO usuarios "
                + "(nome, email, senha_hash, perfil, ativo) "
                + "VALUES (?, ?, ?, 'ADMIN', 1)";

        try (Connection conn = Conexao.conectar();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, nome);
            stmt.setString(2, email);
            stmt.setString(3, senhaHash);

            stmt.executeUpdate();
        }
    }

    public void cadastrarCliente(
            String nome, String email, String senhaHash)
            throws SQLException {

        String sql = "INSERT INTO usuarios "
                + "(nome, email, senha_hash, perfil, ativo) "
                + "VALUES (?, ?, ?, 'CLIENTE', 1)";

        try (Connection conn = Conexao.conectar();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, nome);
            stmt.setString(2, email);
            stmt.setString(3, senhaHash);

            stmt.executeUpdate();
        }
    }
}
