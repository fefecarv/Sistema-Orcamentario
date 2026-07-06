package br.com.projeto.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import br.com.projeto.dao.OrcamentoDAO;
import br.com.projeto.model.Orcamento;

@WebServlet("/AdicionarItemOrcamento")
public class OrcamentoController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String item = request.getParameter("item");
        int qtd = Integer.parseInt(request.getParameter("quantidade"));
        double valor = Double.parseDouble(request.getParameter("valor"));

        Orcamento novoItem = new Orcamento(item, qtd, valor);
        OrcamentoDAO dao = new OrcamentoDAO();
        dao.salvarItem(novoItem);

        // Após adicionar, volta para a visualização do orçamento atualizada
        response.sendRedirect("pages/visualizarOrcamento.jsp");
    }
}