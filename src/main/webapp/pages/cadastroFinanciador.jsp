<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.projeto.dao.FinanciadorDAO" %>
<%@ page import="br.com.projeto.model.Financiador" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gerenciar Financiadores</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f6f9; }
        .container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); max-width: 600px; margin: 0 auto; }
        h2 { color: #007bff; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"] { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #007bff; color: white; }
        .btn { display: inline-block; padding: 10px 15px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; border: none; cursor: pointer; }
        .btn-success { background-color: #28a745; }
        .back-link { display: inline-block; margin-top: 15px; color: #6c757d; text-decoration: none; }
    </style>
</head>
<body>

<div class="container">
    <h2>Cadastrar Novo Financiador</h2>
    <form action="../GerenciarFinanciador" method="post">
        <div class="form-group">
            <label for="nome">Nome do Financiador / Órgão Fomento:</label>
            <input type="text" id="nome" name="nome" placeholder="Ex: FAPESB, CNPq..." required>
        </div>
        <button type="submit" class="btn btn-success">Salvar Financiador</button>
    </form>

    <h3>Financiadores Cadastrados (Via FinanciadorDAO)</h3>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nome Instituição</th>
            </tr>
        </thead>
        <tbody>
            <%
                FinanciadorDAO dao = new FinanciadorDAO();
                List<Financiador> lista = dao.listarFinanciadores();
                int idSimulado = 1;
                for(Financiador f : lista) {
            %>
                <tr>
                    <td><%= idSimulado++ %></td>
                    <td><%= f.getNome() %></td>
                </tr>
            <% } %>
        </tbody>
    </table>
    
    <a href="listaProjetos.jsp" class="back-link">← Voltar para Painel</a>
</div>

</body>
</html>