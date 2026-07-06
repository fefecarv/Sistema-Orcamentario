package br.com.projeto.utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexao {
    
    private static final String URL = "jdbc:mysql://localhost:3306/sistema_orcamento_digital?useTimezone=true&serverTimezone=UTC";
    private static final String USUARIO = "root"; 
    private static final String SENHA = "123456";   

    public static Connection getConexao() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USUARIO, SENHA);
        } catch (ClassNotFoundException e) {
            System.out.println("Erro: Driver do MySQL não encontrado! " + e.getMessage());
            return null;
        } catch (SQLException e) {
            System.out.println("Erro ao conectar no banco: " + e.getMessage());
            return null;
        }
    }

    // ==========================================
    // METODO DE TESTE RÁPIDO (SÓ PARA RODAR AGORA)
    // ==========================================
    public static void main(String[] args) {
        System.out.println("Tentando conectar ao banco do Grupo 4...");
        
        Connection testando = Conexao.getConexao();
        
        if (testando != null) {
            System.out.println("===============================================");
            System.out.println("✓ SUCESSO! O Eclipse conectou no seu MySQL!");
            System.out.println("===============================================");
            try {
                testando.close(); // Fecha a conexão de teste
            } catch (SQLException e) {
                e.printStackTrace();
            }
        } else {
            System.out.println("===============================================");
            System.out.println("X ERRO: A conexão falhou. Olhe as mensagens acima.");
            System.out.println("===============================================");
        }
    }
}