<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Cadastrar Livro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Cadastro de Livro via JSP</h1>

    <% if (request.getAttribute("erro") != null) { %>
        <div class="mensagem-erro">
            <%= request.getAttribute("erro") %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/LivroServlet" method="post">
        <input type="hidden" name="acao" value="salvar">

        <div class="form-group">
            <label for="titulo">Título</label>
            <input class="input-text" type="text" id="titulo" name="titulo" value="<%= request.getAttribute("titulo") != null ? request.getAttribute("titulo") : "" %>">
        </div>

        <div class="form-group">
            <label for="autor">Autor</label>
            <input class="input-text" type="text" id="autor" name="autor" value="<%= request.getAttribute("autor") != null ? request.getAttribute("autor") : "" %>">
        </div>

        <div class="form-group">
            <label for="anoPublicacao">Ano de Publicação</label>
            <input class="input-text" type="text" id="anoPublicacao" name="anoPublicacao" value="<%= request.getAttribute("anoPublicacao") != null ? request.getAttribute("anoPublicacao") : "" %>">
        </div>

        <div class="form-group">
            <label for="isbn">ISBN</label>
            <input class="input-text" type="text" id="isbn" name="isbn" maxlength="13" value="<%= request.getAttribute("isbn") != null ? request.getAttribute("isbn") : "" %>">
        </div>

        <div class="button-row">
            <button class="btn btn-primary" type="submit">Salvar Livro</button>
            <a class="btn btn-secondary" href="<%= request.getContextPath() %>/index.jsp">Voltar ao Início</a>
        </div>
    </form>
</div>
</body>
</html>
