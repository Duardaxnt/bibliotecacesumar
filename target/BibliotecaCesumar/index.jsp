<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>BibliotecaCesumar</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 40px;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
        }
        h1 {
            color: #1f4e79;
        }
        p {
            color: #444444;
            line-height: 1.6;
        }
        .menu {
            margin-top: 25px;
        }
        .menu a {
            display: inline-block;
            margin: 10px 10px 0 0;
            padding: 12px 18px;
            background-color: #1f4e79;
            color: #ffffff;
            text-decoration: none;
            border-radius: 6px;
        }
        .menu a:hover {
            background-color: #163955;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>BibliotecaCesumar</h1>
    <p>Sistema web para gerenciamento de livros da biblioteca universitária utilizando Servlet, JSP, JSF e padrão MVC.</p>

    <div class="menu">
        <a href="<%= request.getContextPath() %>/jsp/cadastrar.jsp">Cadastro via JSP</a>
        <a href="<%= request.getContextPath() %>/jsf/cadastroLivro.xhtml">Cadastro via JSF</a>
        <a href="<%= request.getContextPath() %>/LivroServlet?acao=listar">Listar Livros</a>
    </div>
</div>
</body>
</html>
