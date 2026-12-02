
package connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexao {

    private static final String URL = System.getenv().getOrDefault("VERTICE_DB_URL", "jdbc:mysql://localhost:3306/vertice_motors?serverTimezone=America/Sao_Paulo");

    private static final String USUARIO = System.getenv().getOrDefault("VERTICE_DB_USER", "vertice_app");

    private static final String SENHA = System.getenv("VERTICE_DB_PASSWORD");

    public static Connection conectar() throws SQLException {

        if (SENHA == null || SENHA.isBlank()) {
            throw new SQLException("Defina VERTICE_DB_PASSWORD.");
        }
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(
                URL,
                USUARIO,
                SENHA
            );

        } catch (ClassNotFoundException e) {
            throw new SQLException(
                "Driver MySQL não encontrado.", e
            );
        }
    }
}
