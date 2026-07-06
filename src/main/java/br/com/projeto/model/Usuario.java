package br.com.projeto.model;

public class Usuario {
    private int id;
    private String nome;
    private String email;
    private String perfil; // Ex: COORDENADOR, ADMINISTRADOR
    private String statusUsuario;

    public Usuario() {}

    public Usuario(String nome, String email, String perfil, String statusUsuario) {
        this.nome = nome;
        this.email = email;
        this.perfil = perfil;
        this.statusUsuario = statusUsuario;
    }

    // Getters e Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPerfil() { return perfil; }
    public void setPerfil(String perfil) { this.perfil = perfil; }
    public String getStatusUsuario() { return statusUsuario; }
    public void setStatusUsuario(String statusUsuario) { this.statusUsuario = statusUsuario; }
}