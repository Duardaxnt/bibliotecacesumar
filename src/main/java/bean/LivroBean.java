package bean;

import dao.LivroDAO;
import model.Livro;

import javax.faces.application.FacesMessage;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.RequestScoped;
import javax.faces.context.FacesContext;
import java.io.Serializable;
import java.time.Year;
import java.util.List;

/**
 * ManagedBean utilizado pelo JSF para cadastro e listagem simples.
 * Atua como ponte entre a interface XHTML e a camada de dados.
 */
@ManagedBean(name = "livroBean")
@RequestScoped
public class LivroBean implements Serializable {

    private static final long serialVersionUID = 1L;

    private final LivroDAO livroDAO = new LivroDAO();

    private Livro livro = new Livro();
    private String anoPublicacaoTexto;

    public Livro getLivro() {
        return livro;
    }

    public void setLivro(Livro livro) {
        this.livro = livro;
    }

    public String getAnoPublicacaoTexto() {
        return anoPublicacaoTexto;
    }

    public void setAnoPublicacaoTexto(String anoPublicacaoTexto) {
        this.anoPublicacaoTexto = anoPublicacaoTexto;
    }

    /**
     * Método acionado pelo formulário JSF para salvar um novo livro.
     *
     * @return navegação para a própria tela
     */
    public String salvar() {
        String mensagemErro = validarCampos();

        if (mensagemErro != null) {
            FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erro", mensagemErro));
            return null;
        }

        livro.setAnoPublicacao(Integer.parseInt(anoPublicacaoTexto.trim()));
        livro.setTitulo(livro.getTitulo().trim());
        livro.setAutor(livro.getAutor().trim());
        livro.setIsbn(livro.getIsbn().trim());

        livroDAO.salvar(livro);

        FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_INFO, "Sucesso", "Livro cadastrado com sucesso!"));

        livro = new Livro();
        anoPublicacaoTexto = null;
        return null;
    }

    public List<Livro> getLivros() {
        return livroDAO.listarTodos();
    }

    public String excluir(int id) {
        boolean removido = livroDAO.excluirPorId(id);

        if (removido) {
            FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_INFO, "Sucesso", "Livro excluído com sucesso!"));
        } else {
            FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erro", "Livro não encontrado para exclusão."));
        }

        return null;
    }

    private String validarCampos() {
        if (estaVazio(livro.getTitulo()) || estaVazio(livro.getAutor())
                || estaVazio(anoPublicacaoTexto) || estaVazio(livro.getIsbn())) {
            return "Todos os campos são obrigatórios.";
        }

        if (livro.getIsbn().trim().length() != 13) {
            return "O ISBN deve possuir exatamente 13 caracteres.";
        }

        try {
            int ano = Integer.parseInt(anoPublicacaoTexto.trim());
            int anoAtual = Year.now().getValue();

            if (ano <= 0 || ano > anoAtual) {
                return "Informe um ano de publicação válido.";
            }
        } catch (NumberFormatException e) {
            return "O ano de publicação deve conter apenas números válidos.";
        }

        return null;
    }

    private boolean estaVazio(String valor) {
        return valor == null || valor.trim().isEmpty();
    }
}
