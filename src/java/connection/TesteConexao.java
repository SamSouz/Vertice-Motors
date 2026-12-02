
package connection;

import java.sql.Connection;
import java.sql.SQLException;

public class TesteConexao {

    public static void main(String[] args) {

        try (Connection conexao = Conexao.conectar()) {

            if (conexao != null && !conexao.isClosed()) {
                System.out.println("================================");
                System.out.println("CONEXAO REALIZADA COM SUCESSO!");
                System.out.println("Banco: vertice_motors");
                System.out.println("================================");
            }

        } catch (SQLException e) {
            System.out.println("ERRO AO CONECTAR AO BANCO!");
            System.out.println(e.getMessage());
            e.printStackTrace();
        }
    }
}
