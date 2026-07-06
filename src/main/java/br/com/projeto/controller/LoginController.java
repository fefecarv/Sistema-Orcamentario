package br.com.projeto.controller;

import java.io.IOException;
import br.com.projeto.dao.ProjetoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AutenticarLogin")
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Pegamos o que foi digitado, mas não vamos testar no banco
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        // FORÇANDO O ACESSO: Digitou qualquer coisa? Deixa passar direto!
        response.sendRedirect("pages/listaProjetos.jsp");
    }
}