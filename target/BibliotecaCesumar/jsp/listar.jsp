<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Listagem de Livros</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f7fa;
            margin: 0;
            padding: 40px;
        }
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
        }
        h1 {
            color: #1f4e79;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            border-bottom: 1px solid #d9e2ec;
            text-align: left;
        }
        th {
            background-color: #1f4e79;
            color: #ffffff;
        }
        .btn-excluir {
            padding: 8px 12px;
            background-color: #b42318;
            color: #ffffff;
            text-decoration: none;
            border-radius: 5px;
        }
        .btn-excluir:hover {
            background-color: #8a1c13;
        }
        .acoes {
            margin-top: 20px;
        }
        .acoes a {
            color: #1f4e79;
            text-decoration: none;
            margin-right: 15px;
        }
        .mensagem-sucesso {
            background-color: #e7f6ec;
            color: #117a37;
            padding: 12px;
            border-radius: 6px;
            margin-top: 15px;
        }
        .mensagem-erro {
            background-color: #fdecea;
            color: #b42318;
            padding: 12px;
            border-radius: 6px;
            margin-top: 15px;
        }
        .vazio {
            margin-top: 20px;
            color: #555555;
        }
    </style>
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
            <table>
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
                            <a class="btn-excluir"
                               href="${pageContext.request.contextPath}/LivroServlet?acao=excluir&id=${livro.id}"
                               onclick="return confirm('Deseja realmente excluir este livro?');">
                                Excluir
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <p class="vazio">Nenhum livro foi cadastrado até o momento.</p>
        </c:otherwise>
    </c:choose>

    <div class="acoes">
        <a href="${pageContext.request.contextPath}/jsp/cadastrar.jsp">Novo cadastro via JSP</a>
        <a href="${pageContext.request.contextPath}/jsf/cadastroLivro.xhtml">Cadastro via JSF</a>
        <a href="${pageContext.request.contextPath}/index.jsp">Voltar ao início</a>
    </div>
</div>
</body>
</html>
