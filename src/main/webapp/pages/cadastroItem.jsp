<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.projeto.dao.ItemDAO" %>
<%@ page import="br.com.projeto.model.Item" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catálogo de Itens e Rubricas</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f6f9; }
        .container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); max-width: 650px; margin: 0 auto; }
        h2 { color: #6f42c1; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], select { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #6f42c1; color: white; }
        .btn { padding: 10px 15px; background-color: #6f42c1; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .status { color: green; font-weight: bold; }
        .back-link { display: inline-block; margin-top: 15px; color: #6c757d; text-decoration: none; }
    </style>
</head>
<body>

<div class="container">
    <h2>Cadastrar Item no Catálogo (Rubricas)</h2>
    <form action="../GerenciarItem" method="post">
        <div class="form-group">
            <label for="nome">Nome do Insumo/Item:</label>
            <input type="text" id="nome" name="nome" placeholder="Ex: Diárias de Viagem, Computador..." required>
        </div>
        <div class="form-group">
            <label for="categoria">Categoria da Rubrica (Enum):</label>
            <select id="categoria" name="categoria">
                <option>RH</option>
                <option>SERVICO TERCEIRO PJ</option>
                <option>SERVICO TERCEIRO PF</option>
                <option>MATERIAIS</option>
                <option>DIARIAS</option>
                <option>PASSAGENS</option>
            </select>
        </div>
        <button type="submit" class="btn">Cadastrar Item</button>
    </form>

    <h3>Itens Disponíveis para Orçamento (Via ItemDAO)</h3>
    <table>
        <thead>
            <tr>
                <th>Item</th>
                <th>Disponibilidade</th>
            </tr>
        </thead>
        <tbody>
            <%
                ItemDAO dao = new ItemDAO();
                List<Item> lista = dao.listarItensDisponiveis();
                for(Item i : lista) {
            %>
                <tr>
                    <td><%= i.getNome() %></td>
                    <td class="status">Ativo / Liberado</td>
                </tr>
            <% } %>
        </tbody>
    </table>
    
    <a href="listaProjetos.jsp" class="back-link">← Voltar para Painel</a>
</div>

</body>
</html>