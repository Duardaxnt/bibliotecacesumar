<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Listagem de Livros</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Livros Cadastrados</h1>

    <c:if test="${not empty sucesso}">
        <div class="mensagem-sucesso">${sucesso}</div>
    </c:if>

    <c:if test="${not empty erro}">
        <div class="mensagem-erro">${erro}</div>
    </c:if>

    <c:choose>
        <c:when test="${not empty livros}">
            <div class="table-wrapper">
                <table class="table">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Título</th>
                        <th>Autor</th>
                        <th>Ano</th>
                        <th>ISBN</th>
                        <th>Ações</th>
                    </tr>
                    </thead>
                    <tbody>
                <c:forEach var="livro" items="${livros}">
                    <tr>
                        <td>${livro.id}</td>
                        <td>${livro.titulo}</td>
                        <td>${livro.autor}</td>
                        <td>${livro.anoPublicacao}</td>
                        <td>${livro.isbn}</td>
                        <td>
                            <div class="action-buttons">
                                <a class="btn btn-secondary btn-excluir"
                                   href="${pageContext.request.contextPath}/LivroServlet?acao=editar&id=${livro.id}">
                                    Editar
                                </a>
                                <a class="btn btn-secondary btn-excluir"
                                   href="${pageContext.request.contextPath}/LivroServlet?acao=excluir&id=${livro.id}"
                                   onclick="return confirm('Deseja realmente excluir este livro?');">
                                    Excluir
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            </div>
        </c:when>
        <c:otherwise>
            <p class="vazio">Nenhum livro foi cadastrado até o momento.</p>
        </c:otherwise>
    </c:choose>

    <div class="button-row">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/jsp/cadastrar.jsp">Novo cadastro via JSP</a>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/jsf/cadastroLivro.xhtml">Cadastro via JSF</a>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/index.jsp">Voltar ao início</a>
    </div>
</div>
</body>
</html>
