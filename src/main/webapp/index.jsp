<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>BibliotecaCesumar</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <div class="card">
        <div class="header-bar">
            <div>
                <h1 class="page-title">BibliotecaCesumar</h1>
                <p class="page-subtitle">Sistema web moderno para cadastrar e gerenciar livros com Servlet, JSP, JSF e padrão MVC. Ideal para demonstrar um projeto acadêmico limpo e bem organizado.</p>
            </div>
            <span class="badge">Projeto universitário</span>
        </div>

        <div class="button-row">
            <a class="btn btn-primary" href="<%= request.getContextPath() %>/jsp/cadastrar.jsp">Cadastro via JSP</a>
            <a class="btn btn-primary" href="<%= request.getContextPath() %>/jsf/cadastroLivro.xhtml">Cadastro via JSF</a>
            <a class="btn btn-secondary" href="<%= request.getContextPath() %>/LivroServlet?acao=listar">Listar Livros</a>
        </div>
    </div>

    <div class="card" style="margin-top: 24px;">
        <div class="feature-grid">
            <div class="feature-card">
                <h2>Cadastro rápido</h2>
                <p>Formulários claros e responsivos para incluir livros com agilidade.</p>
            </div>
            <div class="feature-card">
                <h2>Visual profissional</h2>
                <p>Design renovado com tipografia e botões suaves para causar boa impressão.</p>
            </div>
            <div class="feature-card">
                <h2>Fluxo completo</h2>
                <p>Exibe um fluxo simples, mas completo de navegação entre cadastro e listagem.</p>
            </div>
        </div>
    </div>
</div>
</body>
</html>
