import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;

public class AgendamentoDAO {

    public boolean cadastrar(Agendamento agendamento) {

        String sql = "INSERT INTO Agendamentos (id_cliente, id_servico, data, horario) VALUES (?, ?, ?, ?)";

        try (Connection conexao = Conexao.conectar()) {

            if (conexao == null) {
                return false;
            }

            try (PreparedStatement stmt = conexao.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {

                stmt.setInt(1, agendamento.getCliente().getIdCliente());
                stmt.setInt(2, agendamento.getServico().getIdServico());
                stmt.setDate(3, Date.valueOf(agendamento.getData()));
                stmt.setTime(4, Time.valueOf(agendamento.getHorario()));

                stmt.executeUpdate();

                try (ResultSet resultado = stmt.getGeneratedKeys()) {
                    if (resultado.next()) {
                        agendamento.setIdAgendamento(resultado.getInt(1));
                    }
                }

                System.out.println("Agendamento cadastrado no banco com sucesso!");
                return true;
            }

        } catch (SQLException | IllegalArgumentException e) {
            System.out.println("Erro ao cadastrar agendamento: " + e.getMessage());
            return false;
        }
    }

    public List<Agendamento> listar() {

        List<Agendamento> agendamentos = new ArrayList<>();

        String sql = "SELECT a.id_agendamento, a.data, a.horario, " +
                "c.id_cliente, c.nome AS cliente_nome, c.telefone, " +
                "s.id_servico, s.nome AS servico_nome, s.preco, s.duracao " +
                "FROM Agendamentos a " +
                "INNER JOIN Clientes c ON a.id_cliente = c.id_cliente " +
                "INNER JOIN Servicos s ON a.id_servico = s.id_servico " +
                "ORDER BY a.data, a.horario";

        try (Connection conexao = Conexao.conectar()) {

            if (conexao == null) {
                return agendamentos;
            }

            try (PreparedStatement stmt = conexao.prepareStatement(sql);
                 ResultSet resultado = stmt.executeQuery()) {

                while (resultado.next()) {

                    Cliente cliente = new Cliente(
                            resultado.getString("cliente_nome"),
                            resultado.getString("telefone")
                    );

                    cliente.setIdCliente(resultado.getInt("id_cliente"));

                    Servico servico = new Servico(
                            resultado.getString("servico_nome"),
                            resultado.getDouble("preco"),
                            resultado.getInt("duracao")
                    );

                    servico.setIdServico(resultado.getInt("id_servico"));

                    Agendamento agendamento = new Agendamento(
                            cliente,
                            servico,
                            resultado.getDate("data").toString(),
                            resultado.getTime("horario").toString()
                    );

                    agendamento.setIdAgendamento(
                            resultado.getInt("id_agendamento")
                    );

                    agendamentos.add(agendamento);
                }
            }

        } catch (SQLException e) {
            System.out.println("Erro ao listar agendamentos: " + e.getMessage());
        }

        return agendamentos;
    }

    public boolean cancelar(int idAgendamento) {

        String sql = "DELETE FROM Agendamentos WHERE id_agendamento = ?";

        try (Connection conexao = Conexao.conectar()) {

            if (conexao == null) {
                return false;
            }

            try (PreparedStatement stmt = conexao.prepareStatement(sql)) {

                stmt.setInt(1, idAgendamento);

                int linhasAfetadas = stmt.executeUpdate();

                return linhasAfetadas > 0;
            }

        } catch (SQLException e) {
            System.out.println("Erro ao cancelar agendamento: " + e.getMessage());
            return false;
        }
    }
}