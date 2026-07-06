package br.com.projeto.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import br.com.projeto.model.Projeto;
import br.com.projeto.dao.ProjetoDAO;

@WebServlet("/CadastrarProjeto")
public class ProjetoController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Coleta os dados que o usuário digitou na tela do Grupo 4
        String titulo = request.getParameter("titulo");
        String descricao = request.getParameter("descricao");

        // Monta o objeto do Modelo
        Projeto novoProjeto = new Projeto(titulo, descricao);
        
        // Chama o DAO para gravar no MySQL
        ProjetoDAO dao = new ProjetoDAO();
        boolean sucesso = dao.cadastrarProjeto(novoProjeto);

        if (sucesso) {
            // Se gravou no banco, joga para a página de sucesso
            response.sendRedirect("pages/listaProjetos.jsp?titulo=" + titulo + "&descricao=" + descricao + "&status=sucesso");
        } else {
            response.getWriter().println("Erro ao salvar no banco. Olhe o Console do Eclipse para ver o motivo.");
        }
    }
}