<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.projeto.dao.ProjetoDAO" %>
<%@ page import="br.com.projeto.model.Projeto" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Projetos Cadastrados</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f6f9; }
        .container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #007bff; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #007bff; color: white; }
        tr:hover { background-color: #f5f5f5; }
        .status { padding: 5px 10px; border-radius: 4px; font-weight: bold; font-size: 12px; }
        .status-rascunho { background-color: #ffc107; color: #212529; }
        .btn-voltar { display: inline-block; margin-top: 20px; padding: 10px 15px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>

<div class="container">
    <h2>Projetos de Orçamentação - Grupo 4</h2>
    <p>Abaixo estão listados os dados trazidos direto do banco de dados MySQL:</p>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Título do Projeto</th>
                <th>Descrição</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <%
                ProjetoDAO dao = new ProjetoDAO();
                List<Projeto> projetos = dao.listarProjetos();
                
                if(projetos.isEmpty()) {
            %>
                <tr>
                    <td colspan="4" style="text-align: center; color: #777;">Nenhum projeto encontrado no banco ou falha na conexão.</td>
                </tr>
            <%
                } else {
                    for(Projeto p : projetos) {
            %>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><strong><%= p.getTitulo() %></strong></td>
                    <td><%= p.getDescricao() %></td>
                    <td><span class="status status-rascunho"><%= p.getStatusProjeto() %></span></td>
                </tr>
            <%
                    }
                }
            %>
        </tbody>
    </table>

    <a href="cadastroProjeto.jsp" class="btn-voltar">← Cadastrar Novo Projeto</a>
</div>

</body>
</html>