<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Livro" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Editar Livro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <div class="card">
        <h1>Editar Livro</h1>

        <% if (request.getAttribute("erro") != null) { %>
            <div class="mensagem-erro">
                <%= request.getAttribute("erro") %>
            </div>
        <% } %>

        <%
            Livro livro = (Livro) request.getAttribute("livro");
            int id = livro != null ? livro.getId() : (request.getAttribute("id") != null ? Integer.parseInt((String) request.getAttribute("id")) : 0);
            String titulo = livro != null ? livro.getTitulo() : (request.getAttribute("titulo") != null ? (String) request.getAttribute("titulo") : "");
            String autor = livro != null ? livro.getAutor() : (request.getAttribute("autor") != null ? (String) request.getAttribute("autor") : "");
            String ano = livro != null ? String.valueOf(livro.getAnoPublicacao()) : (request.getAttribute("anoPublicacao") != null ? (String) request.getAttribute("anoPublicacao") : "");
            String isbn = livro != null ? livro.getIsbn() : (request.getAttribute("isbn") != null ? (String) request.getAttribute("isbn") : "");
        %>

        <form action="<%= request.getContextPath() %>/LivroServlet" method="post">
            <input type="hidden" name="acao" value="atualizar">
            <input type="hidden" name="id" value="<%= id %>">

            <div class="form-group">
                <label for="titulo">Título</label>
                <input class="input-text" type="text" id="titulo" name="titulo" value="<%= titulo %>">
            </div>

            <div class="form-group">
                <label for="autor">Autor</label>
                <input class="input-text" type="text" id="autor" name="autor" value="<%= autor %>">
            </div>

            <div class="form-group">
                <label for="anoPublicacao">Ano de Publicação</label>
                <input class="input-text" type="text" id="anoPublicacao" name="anoPublicacao" value="<%= ano %>">
            </div>

            <div class="form-group">
                <label for="isbn">ISBN</label>
                <input class="input-text" type="text" id="isbn" name="isbn" maxlength="13" value="<%= isbn %>">
            </div>

            <div class="button-row">
                <button class="btn btn-primary" type="submit">Salvar Alterações</button>
                <a class="btn btn-secondary" href="<%= request.getContextPath() %>/LivroServlet?acao=listar">Cancelar</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
