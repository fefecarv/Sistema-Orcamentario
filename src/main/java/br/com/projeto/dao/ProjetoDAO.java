package br.com.projeto.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import br.com.projeto.model.Projeto;
import br.com.projeto.utils.Conexao;

public class ProjetoDAO {

    // Método de Cadastrar (Insert)
    public boolean cadastrarProjeto(Projeto projeto) {
        String sql = "INSERT INTO projeto (coordenador_id, titulo, status_projeto, descricao) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = Conexao.getConexao()) {
            if (conn == null) return false;
            
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setInt(1, 1); 
                stmt.setString(2, projeto.getTitulo());
                stmt.setString(3, projeto.getStatusProjeto()); 
                stmt.setString(4, projeto.getDescricao());

                stmt.executeUpdate();
                return true;
            }
        } catch (SQLException e) {
            System.out.println("Erro ao inserir projeto no banco: " + e.getMessage());
            return false;
        }
    }

    // Método de Listar (Select)
    public List<Projeto> listarProjetos() {
        List<Projeto> lista = new ArrayList<>();
        String sql = "SELECT * FROM projeto";
        
        Connection conn = Conexao.getConexao();
        if (conn == null) {
            System.out.println("Erro crítico: Conexão retornou nula no ProjetoDAO!");
            return lista; 
        }
        
        try (PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Projeto p = new Projeto();
                p.setId(rs.getInt("id"));
                p.setTitulo(rs.getString("titulo"));
                p.setDescricao(rs.getString("descricao"));
                p.setStatusProjeto(rs.getString("status_projeto"));
                lista.add(p);
            }
        } catch (SQLException e) {
            System.out.println("Erro ao executar SELECT de projetos: " + e.getMessage());
        } finally {
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
        return lista;
    }

    // Método de Validar Login REAL integrado ao Banco de Dados
    public boolean validarLogin(String email, String senha) {
    	String sql = "SELECT * FROM usuario WHERE email = ? AND senha_hash = ?";
        Connection conn = Conexao.getConexao();
        
        if (conn == null) return false;
        
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, email);
            stmt.setString(2, senha);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return true; // Encontrou o usuário certinho no banco!
                }
            }
        } catch (SQLException e) {
            System.out.println("Erro ao validar login no banco: " + e.getMessage());
        } finally {
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
        return false;
    }
}