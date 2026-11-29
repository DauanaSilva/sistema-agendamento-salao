public class Cliente extends Pessoa {

    private int idCliente;

    public Cliente(String nome, String telefone) {
        super(nome, telefone);
    }

    public int getIdCliente() {
        return idCliente;
    }

    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }

    @Override
    public void exibirDados() {
        System.out.println("Cliente: " + getNome());
        System.out.println("Telefone: " + getTelefone());
    }
}