package model;

import java.io.Serializable;

/**
 * Representa a entidade Livro do sistema.
 * Esta classe faz parte da camada Model do padrão MVC.
 */
public class Livro implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String titulo;
    private String autor;
    private int anoPublicacao;
    private String isbn;

    public Livro() {
    }

    public Livro(int id, String titulo, String autor, int anoPublicacao, String isbn) {
        this.id = id;
        this.titulo = titulo;
        this.autor = autor;
        this.anoPublicacao = anoPublicacao;
        this.isbn = isbn;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getAutor() {
        return autor;
    }

    public void setAutor(String autor) {
        this.autor = autor;
    }

    public int getAnoPublicacao() {
        return anoPublicacao;
    }

    public void setAnoPublicacao(int anoPublicacao) {
        this.anoPublicacao = anoPublicacao;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }
}
