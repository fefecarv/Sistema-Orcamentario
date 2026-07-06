package br.com.projeto.dao;

import java.util.ArrayList;
import java.util.List;
import br.com.projeto.model.Usuario;

public class UsuarioDAO {

    // Simula a listagem de usuários/coordenadores do sistema
    public List<Usuario> listarUsuarios() {
        List<Usuario> lista = new ArrayList<>();
        
        // Dados fictícios baseados no seu banco para fazer volume na estrutura
        lista.add(new Usuario("Coordenador Geral", "coordenador@ifba.edu.br", "COORDENADOR", "ATIVO"));
        lista.add(new Usuario("Admin do Sistema", "admin@ifba.edu.br", "ADMINISTRADOR", "ATIVO"));
        
        return lista;
    }

    public boolean salvarUsuario(Usuario usuario) {
        return true; // Simula a gravação
    }
}