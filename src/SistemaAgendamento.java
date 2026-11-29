import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

public class SistemaAgendamento {

    private List<Cliente> clientes = new ArrayList<>();
    private List<Servico> servicos = new ArrayList<>();
    private List<Agendamento> agendamentos = new ArrayList<>();

    public SistemaAgendamento() {

        ClienteDAO clienteDAO = new ClienteDAO();
        ServicoDAO servicoDAO = new ServicoDAO();
        AgendamentoDAO agendamentoDAO = new AgendamentoDAO();

        clientes.addAll(clienteDAO.listar());
        servicos.addAll(servicoDAO.listar());
        agendamentos.addAll(agendamentoDAO.listar());

        System.out.println("Dados carregados do banco de dados!");
    }

    public void adicionarCliente(Cliente cliente) {
        clientes.add(cliente);
    }

    public void adicionarServico(Servico servico) {
        servicos.add(servico);
    }

    public boolean horarioOcupado(String data, String horario) {

        for (Agendamento existente : agendamentos) {

            String horarioExistente = existente.getHorario().substring(0, 5);
            String horarioNovo = horario.substring(0, 5);

            if (existente.getData().equals(data)
                    && horarioExistente.equals(horarioNovo)) {
                return true;
            }
        }

        return false;
    }

    public void adicionarAgendamento(Agendamento agendamento) {

        if (horarioOcupado(agendamento.getData(), agendamento.getHorario())) {
            System.out.println("Horário já está ocupado!");
            return;
        }

        agendamentos.add(agendamento);
        System.out.println("Agendamento realizado com sucesso!");
    }

    public List<Cliente> getClientes() {
        return clientes;
    }

    public List<Servico> getServicos() {
        return servicos;
    }

    public void listarClientes() {
        System.out.println("\n--- CLIENTES ---");

        if (clientes.isEmpty()) {
            System.out.println("Nenhum cliente cadastrado.");
            return;
        }

        for (Cliente cliente : clientes) {
            cliente.exibirDados();
            System.out.println();
        }
    }

    public void listarServicos() {
        System.out.println("\n--- SERVIÇOS ---");

        if (servicos.isEmpty()) {
            System.out.println("Nenhum serviço cadastrado.");
            return;
        }

        for (Servico servico : servicos) {
            servico.exibirServico();
            System.out.println();
        }
    }

    public void listarAgendamentos() {
        System.out.println("\n--- AGENDAMENTOS ---");

        if (agendamentos.isEmpty()) {
            System.out.println("Nenhum agendamento cadastrado.");
            return;
        }

        for (int i = 0; i < agendamentos.size(); i++) {
            System.out.println("Agendamento " + (i + 1));
            agendamentos.get(i).exibirAgendamento();
            System.out.println();
        }
    }

    public void cancelarAgendamento() {

        if (agendamentos.isEmpty()) {
            System.out.println("Não existem agendamentos para cancelar.");
            return;
        }

        Scanner scanner = new Scanner(System.in);

        listarAgendamentos();

        System.out.print("Digite o número do agendamento que deseja cancelar: ");
        int numero = scanner.nextInt();

        if (numero >= 1 && numero <= agendamentos.size()) {

            Agendamento agendamento = agendamentos.get(numero - 1);
            AgendamentoDAO agendamentoDAO = new AgendamentoDAO();

            if (agendamentoDAO.cancelar(agendamento.getIdAgendamento())) {
                agendamentos.remove(numero - 1);
                System.out.println("Agendamento cancelado com sucesso!");
            } else {
                System.out.println("Não foi possível cancelar o agendamento no banco de dados.");
            }

        } else {
            System.out.println("Número de agendamento inválido.");
        }
    }

    public void consultarHorarios(String data) {

        System.out.println("\n--- HORÁRIOS PARA " + data + " ---");

        String[] horarios = {
                "09:00", "10:00", "11:00", "12:00", "13:00",
                "14:00", "15:00", "16:00", "17:00", "18:00"
        };

        for (String horario : horarios) {

            if (horarioOcupado(data, horario)) {
                System.out.println(horario + " - Ocupado");
            } else {
                System.out.println(horario + " - Disponível");
            }
        }
    }
}