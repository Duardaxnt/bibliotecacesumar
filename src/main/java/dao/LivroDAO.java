package dao;

import model.Livro;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Responsável por simular a persistência dos livros em memória.
 * Utiliza uma lista estática compartilhada por toda a aplicação.
 */
public class LivroDAO {

    private static final List<Livro> LIVROS = new ArrayList<>();
    private static final AtomicInteger GERADOR_ID = new AtomicInteger(1);

    /**
     * Salva um novo livro na lista em memória.
     *
     * @param livro livro a ser salvo
     */
    public void salvar(Livro livro) {
        livro.setId(GERADOR_ID.getAndIncrement());
        LIVROS.add(livro);
    }

    /**
     * Retorna uma cópia somente leitura da lista de livros.
     *
     * @return lista de livros cadastrados
     */
    public List<Livro> listarTodos() {
        return Collections.unmodifiableList(new ArrayList<>(LIVROS));
    }

    /**
     * Busca um livro pelo ID.
     *
     * @param id identificador do livro
     * @return o livro encontrado ou null
     */
    public Livro buscarPorId(int id) {
        for (Livro livro : LIVROS) {
            if (livro.getId() == id) {
                return livro;
            }
        }
        return null;
    }

    /**
     * Atualiza um livro existente.
     *
     * @param livroAtualizado livro com dados atualizados
     * @return true se o livro foi encontrado e atualizado
     */
    public boolean atualizar(Livro livroAtualizado) {
        for (int i = 0; i < LIVROS.size(); i++) {
            Livro livro = LIVROS.get(i);
            if (livro.getId() == livroAtualizado.getId()) {
                LIVROS.set(i, livroAtualizado);
                return true;
            }
        }
        return false;
    }

    /**
     * Exclui um livro com base no ID informado.
     *
     * @param id identificador do livro
     * @return true quando o livro for encontrado e removido
     */
    public boolean excluirPorId(int id) {
        Iterator<Livro> iterator = LIVROS.iterator();
        while (iterator.hasNext()) {
            Livro livro = iterator.next();
            if (livro.getId() == id) {
                iterator.remove();
                return true;
            }
        }
        return false;
    }
}
