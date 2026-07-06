package br.com.projeto.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import br.com.projeto.dao.UsuarioDAO;
import br.com.projeto.model.Usuario;

@WebServlet("/GerenciarUsuario")
public class UsuarioController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String perfil = request.getParameter("perfil");

        Usuario novoUsuario = new Usuario(nome, email, perfil, "ATIVO");
        UsuarioDAO dao = new UsuarioDAO();
        dao.salvarUsuario(novoUsuario);

        // Após gerenciar, redireciona de volta para onde fizer sentido
        response.sendRedirect("pages/listaProjetos.jsp");
    }
}