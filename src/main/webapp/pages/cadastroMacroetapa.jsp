<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.projeto.dao.MacroetapaDAO" %>
<%@ page import="br.com.projeto.model.Macroetapa" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Macroetapas do Projeto</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f6f9; }
        .container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); max-width: 700px; margin: 0 auto; }
        h2 { color: #e67e22; }
        .form-row { display: flex; gap: 10px; margin-bottom: 15px; }
        .form-group { flex: 1; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"] { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #e67e22; color: white; }
        .btn { padding: 10px 15px; background-color: #e67e22; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .back-link { display: inline-block; margin-top: 15px; color: #6c757d; text-decoration: none; }
    </style>
</head>
<body>

<div class="container">
    <h2>Vincular Macroetapa ao Projeto</h2>
    <form action="../GerenciarMacroetapa" method="post">
        <div class="form-row">
            <div class="form-group" style="flex: 0 0 100px;">
                <label for="numero">Número:</label>
                <input type="text" id="numero" name="numero" placeholder="Ex: 01" required>
            </div>
            <div class="form-group">
                <label for="descricao">Descrição da Etapa:</label>
                <input type="text" id="descricao" name="descricao" placeholder="Ex: Desenvolvimento do Módulo Financeiro" required>
            </div>
        </div>
        <button type="submit" class="btn">Adicionar Etapa</button>
    </form>

    <h3>Macroetapas Ativas (Via MacroetapaDAO)</h3>
    <table>
        <thead>
            <tr>
                <th>Número</th>
                <th>Descrição Cadastrada</th>
            </tr>
        </thead>
        <tbody>
            <%
                MacroetapaDAO dao = new MacroetapaDAO();
                List<Macroetapa> lista = dao.listarPorProjeto(1);
                for(Macroetapa m : lista) {
            %>
                <tr>
                    <td><strong><%= m.getNumero() %></strong></td>
                    <td><%= m.getDescricao() %></td>
                </tr>
            <% } %>
        </tbody>
    </table>
    
    <a href="listaProjetos.jsp" class="back-link">← Voltar para Painel</a>
</div>

</body>
</html>