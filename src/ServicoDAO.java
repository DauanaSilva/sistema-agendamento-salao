import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ServicoDAO {

    public boolean cadastrar(Servico servico) {

        String sql = "INSERT INTO Servicos (nome, preco, duracao) VALUES (?, ?, ?)";

        try (Connection conexao = Conexao.conectar()) {

            if (conexao == null) {
                return false;
            }

            try (PreparedStatement stmt = conexao.prepareStatement(
                    sql, PreparedStatement.RETURN_GENERATED_KEYS)) {

                stmt.setString(1, servico.getNome());
                stmt.setDouble(2, servico.getPreco());
                stmt.setInt(3, servico.getDuracao());

                stmt.executeUpdate();

                try (ResultSet resultado = stmt.getGeneratedKeys()) {
                    if (resultado.next()) {
                        servico.setIdServico(resultado.getInt(1));
                    }
                }

                System.out.println("Serviço cadastrado no banco com sucesso!");
                return true;
            }

        } catch (SQLException e) {
            System.out.println("Erro ao cadastrar serviço: " + e.getMessage());
            return false;
        }
    }

    public List<Servico> listar() {

        List<Servico> servicos = new ArrayList<>();

        String sql = "SELECT * FROM Servicos";

        try (Connection conexao = Conexao.conectar()) {

            if (conexao == null) {
                return servicos;
            }

            try (PreparedStatement stmt = conexao.prepareStatement(sql);
                 ResultSet resultado = stmt.executeQuery()) {

                while (resultado.next()) {

                    Servico servico = new Servico(
                            resultado.getString("nome"),
                            resultado.getDouble("preco"),
                            resultado.getInt("duracao")
                    );

                    servico.setIdServico(resultado.getInt("id_servico"));

                    servicos.add(servico);
                }
            }

        } catch (SQLException e) {
            System.out.println("Erro ao listar serviços: " + e.getMessage());
        }

        return servicos;
    }
}