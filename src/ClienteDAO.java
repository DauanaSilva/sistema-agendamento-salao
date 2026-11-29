import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ClienteDAO {

    public boolean cadastrar(Cliente cliente) {

        String sql = "INSERT INTO Clientes (nome, telefone) VALUES (?, ?)";

        try (Connection conexao = Conexao.conectar()) {

            if (conexao == null) {
                return false;
            }

            try (PreparedStatement stmt = conexao.prepareStatement(
                    sql, PreparedStatement.RETURN_GENERATED_KEYS)) {

                stmt.setString(1, cliente.getNome());
                stmt.setString(2, cliente.getTelefone());
                stmt.executeUpdate();

                try (ResultSet resultado = stmt.getGeneratedKeys()) {
                    if (resultado.next()) {
                        cliente.setIdCliente(resultado.getInt(1));
                    }
                }

                System.out.println("Cliente cadastrado no banco com sucesso!");
                return true;
            }

        } catch (SQLException e) {
            System.out.println("Erro ao cadastrar cliente: " + e.getMessage());
            return false;
        }
    }

    public List<Cliente> listar() {

        List<Cliente> clientes = new ArrayList<>();

        String sql = "SELECT * FROM Clientes";

        try (Connection conexao = Conexao.conectar()) {

            if (conexao == null) {
                return clientes;
            }

            try (PreparedStatement stmt = conexao.prepareStatement(sql);
                 ResultSet resultado = stmt.executeQuery()) {

                while (resultado.next()) {

                    Cliente cliente = new Cliente(
                            resultado.getString("nome"),
                            resultado.getString("telefone")
                    );

                    cliente.setIdCliente(resultado.getInt("id_cliente"));

                    clientes.add(cliente);
                }
            }

        } catch (SQLException e) {
            System.out.println("Erro ao listar clientes: " + e.getMessage());
        }

        return clientes;
    }
}