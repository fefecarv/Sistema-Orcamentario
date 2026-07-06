package br.com.projeto.model;

public class Projeto {
    private int id;
    private String titulo;
    private String descricao;
    private String statusProjeto;

    // Construtor vazio (essencial para o Java)
    public Projeto() {}

    // Construtor cheio para o seu Controller criar o objeto rápido
    public Projeto(String titulo, String descricao) {
        this.titulo = titulo;
        this.descricao = descricao;
        this.statusProjeto = "RASCUNHO"; // Bate com o DEFAULT do seu banco
    }

    // Getters e Setters para o DAO conseguir ler e gravar os dados
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }

    public String getDescricao() { return descricao; }
    public void setDescricao(String descricao) { this.descricao = descricao; }

    public String getStatusProjeto() { return statusProjeto; }
    public void setStatusProjeto(String statusProjeto) { this.statusProjeto = statusProjeto; }
}