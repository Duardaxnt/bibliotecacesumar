package controller;

import dao.LivroDAO;
import model.Livro;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.Year;

/**
 * Controller principal responsável por receber as requisições HTTP
 * e direcionar o fluxo entre View (JSP) e Model/DAO.
 */
@WebServlet("/LivroServlet")
public class LivroServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final LivroDAO livroDAO = new LivroDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String acao = request.getParameter("acao");

        if (acao == null || acao.trim().isEmpty()) {
            acao = "listar";
        }

        switch (acao) {
            case "excluir":
                excluirLivro(request, response);
                break;
            case "editar":
                editarLivro(request, response);
                break;
            case "listar":
            default:
                listarLivros(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String acao = request.getParameter("acao");

        if ("salvar".equals(acao)) {
            salvarLivro(request, response);
        } else if ("atualizar".equals(acao)) {
            atualizarLivro(request, response);
        } else {
            doGet(request, response);
        }
    }

    private void salvarLivro(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String titulo = request.getParameter("titulo");
        String autor = request.getParameter("autor");
        String anoTexto = request.getParameter("anoPublicacao");
        String isbn = request.getParameter("isbn");

        String mensagemErro = validarCampos(titulo, autor, anoTexto, isbn);

        if (mensagemErro != null) {
            request.setAttribute("erro", mensagemErro);
            request.setAttribute("titulo", titulo);
            request.setAttribute("autor", autor);
            request.setAttribute("anoPublicacao", anoTexto);
            request.setAttribute("isbn", isbn);
            request.getRequestDispatcher("/jsp/cadastrar.jsp").forward(request, response);
            return;
        }

        Livro livro = new Livro();
        livro.setTitulo(titulo.trim());
        livro.setAutor(autor.trim());
        livro.setAnoPublicacao(Integer.parseInt(anoTexto.trim()));
        livro.setIsbn(isbn.trim());

        livroDAO.salvar(livro);

        response.sendRedirect(request.getContextPath() + "/LivroServlet?acao=listar&sucesso="
                + codificar("Livro cadastrado com sucesso!"));
    }

    private void listarLivros(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("livros", livroDAO.listarTodos());
        request.setAttribute("sucesso", request.getParameter("sucesso"));
        request.setAttribute("erro", request.getParameter("erro"));
        request.getRequestDispatcher("/jsp/listar.jsp").forward(request, response);
    }

    private void excluirLivro(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String idTexto = request.getParameter("id");

        try {
            int id = Integer.parseInt(idTexto);
            boolean removido = livroDAO.excluirPorId(id);

            if (removido) {
                response.sendRedirect(request.getContextPath()
                        + "/LivroServlet?acao=listar&sucesso=" + codificar("Livro excluido com sucesso!"));
            } else {
                response.sendRedirect(request.getContextPath()
                        + "/LivroServlet?acao=listar&erro=" + codificar("Livro nao encontrado para exclusao."));
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath()
                    + "/LivroServlet?acao=listar&erro=" + codificar("ID invalido informado para exclusao."));
        }
    }

    private void editarLivro(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idTexto = request.getParameter("id");

        try {
            int id = Integer.parseInt(idTexto);
            Livro livro = livroDAO.buscarPorId(id);

            if (livro != null) {
                request.setAttribute("livro", livro);
                request.getRequestDispatcher("/jsp/editar.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath()
                        + "/LivroServlet?acao=listar&erro=" + codificar("Livro nao encontrado para edicao."));
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath()
                    + "/LivroServlet?acao=listar&erro=" + codificar("ID invalido informado para edicao."));
        }
    }

    private void atualizarLivro(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idTexto = request.getParameter("id");
        String titulo = request.getParameter("titulo");
        String autor = request.getParameter("autor");
        String anoTexto = request.getParameter("anoPublicacao");
        String isbn = request.getParameter("isbn");

        String mensagemErro = validarCampos(titulo, autor, anoTexto, isbn);

        if (mensagemErro != null) {
            request.setAttribute("erro", mensagemErro);
            request.setAttribute("id", idTexto);
            request.setAttribute("titulo", titulo);
            request.setAttribute("autor", autor);
            request.setAttribute("anoPublicacao", anoTexto);
            request.setAttribute("isbn", isbn);
            request.getRequestDispatcher("/jsp/editar.jsp").forward(request, response);
            return;
        }

        try {
            int id = Integer.parseInt(idTexto);
            Livro livro = livroDAO.buscarPorId(id);

            if (livro != null) {
                livro.setTitulo(titulo.trim());
                livro.setAutor(autor.trim());
                livro.setAnoPublicacao(Integer.parseInt(anoTexto.trim()));
                livro.setIsbn(isbn.trim());

                livroDAO.atualizar(livro);

                response.sendRedirect(request.getContextPath() + "/LivroServlet?acao=listar&sucesso="
                        + codificar("Livro atualizado com sucesso!"));
            } else {
                response.sendRedirect(request.getContextPath()
                        + "/LivroServlet?acao=listar&erro=" + codificar("Livro nao encontrado para atualizacao."));
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath()
                    + "/LivroServlet?acao=listar&erro=" + codificar("ID ou ano invalidos."));
        }
    }

    /**
     * Centraliza as validações obrigatórias do cadastro via JSP/Servlet.
     *
     * @return mensagem amigável de erro ou null quando os dados forem válidos
     */
    private String validarCampos(String titulo, String autor, String anoTexto, String isbn) {
        if (estaVazio(titulo) || estaVazio(autor) || estaVazio(anoTexto) || estaVazio(isbn)) {
            return "Todos os campos são obrigatórios.";
        }

        if (isbn.trim().length() != 13) {
            return "O ISBN deve possuir exatamente 13 caracteres.";
        }

        try {
            int ano = Integer.parseInt(anoTexto.trim());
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

    private String codificar(String valor) {
        return URLEncoder.encode(valor, StandardCharsets.UTF_8);
    }
}
