<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Cadastrar Livro</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef2f7;
            margin: 0;
            padding: 40px;
        }
        .container {
            max-width: 700px;
            margin: 0 auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
        }
        h1 {
            color: #1f4e79;
        }
        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }
        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border: 1px solid #c5ced8;
            border-radius: 6px;
            box-sizing: border-box;
        }
        .actions {
            margin-top: 20px;
        }
        .btn {
            padding: 12px 18px;
            border: none;
            border-radius: 6px;
            background-color: #1f4e79;
            color: #ffffff;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #163955;
        }
        .link {
            margin-left: 10px;
            color: #1f4e79;
            text-decoration: none;
        }
        .mensagem-erro {
            background-color: #fdecea;
            color: #b42318;
            padding: 12px;
            border-radius: 6px;
            margin-top: 15px;
        }
    </style>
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

        <label for="titulo">Título</label>
        <input type="text" id="titulo" name="titulo" value="<%= request.getAttribute("titulo") != null ? request.getAttribute("titulo") : "" %>">

        <label for="autor">Autor</label>
        <input type="text" id="autor" name="autor" value="<%= request.getAttribute("autor") != null ? request.getAttribute("autor") : "" %>">

        <label for="anoPublicacao">Ano de Publicação</label>
        <input type="text" id="anoPublicacao" name="anoPublicacao" value="<%= request.getAttribute("anoPublicacao") != null ? request.getAttribute("anoPublicacao") : "" %>">

        <label for="isbn">ISBN</label>
        <input type="text" id="isbn" name="isbn" maxlength="13" value="<%= request.getAttribute("isbn") != null ? request.getAttribute("isbn") : "" %>">

        <div class="actions">
            <button class="btn" type="submit">Salvar Livro</button>
            <a class="link" href="<%= request.getContextPath() %>/index.jsp">Voltar ao Início</a>
        </div>
    </form>
</div>
</body>
</html>
