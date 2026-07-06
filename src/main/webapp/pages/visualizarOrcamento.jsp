<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.projeto.dao.OrcamentoDAO" %>
<%@ page import="br.com.projeto.model.Orcamento" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalhes do Orçamento</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f6f9; }
        .container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); max-width: 800px; margin: 0 auto; }
        h2 { color: #007bff; }
        .meta-info { background: #e9ecef; padding: 15px; border-radius: 6px; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #28a745; color: white; }
        .total-box { text-align: right; margin-top: 20px; font-size: 18px; font-weight: bold; color: #28a745; }
        .btn { display: inline-block; padding: 10px 15px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; margin-top: 20px; }
    </style>
</head>
<body>

<div class="container">
    <h2>Orçamento Estimado - Projeto Grupo 4</h2>
    
    <div class="meta-info">
        <p><strong>Projeto:</strong> Expansão de Infraestrutura Digital</p>
        <p><strong>Status:</strong> Em Análise de Custo</p>
        <p><strong>Coordenador Responsável:</strong> Equipe Grupo 4</p>
    </div>

    <h3>Itens de Custo Cadastrados (Via OrcamentoDAO)</h3>
    <table>
        <thead>
            <tr>
                <th>Item / Insumo</th>
                <th>Quantidade</th>
                <th>Valor Unitário</th>
                <th>Total Parcial</th>
            </tr>
        </thead>
        <tbody>
            <%
                OrcamentoDAO dao = new OrcamentoDAO();
                List<Orcamento> itens = dao.listarItensPorProjeto(1);
                double valorTotal = 0;
                
                for(Orcamento item : itens) {
                    double totalParcial = item.getQuantidade() * item.getValorUnitario();
                    valorTotal += totalParcial;
            %>
                <tr>
                    <td><%= item.getItemInsumo() %></td>
                    <td><%= item.getQuantidade() %></td>
                    <td>R$ <%= String.format("%.2f", item.getValorUnitario()) %></td>
                    <td><strong>R$ <%= String.format("%.2f", totalParcial) %></strong></td>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>

    <div class="total-box">
        Valor Total do Orçamento: R$ <%= String.format("%.2f", valorTotal) %>
    </div>

    <a href="listaProjetos.jsp" class="btn">← Voltar para Projetos</a>
</div>

</body>
</html>