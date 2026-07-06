package br.com.projeto.model;

public class Financiador {
    private int id;
    private String nome;

    public Financiador(String nome) { this.nome = nome; }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
}