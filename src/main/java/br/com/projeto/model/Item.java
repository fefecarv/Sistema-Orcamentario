package br.com.projeto.model;

public class Item {
    private int id;
    private String nome;
    private boolean ativo;

    public Item() {}
    public Item(String nome) {
        this.nome = nome;
        this.ativo = true;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public boolean isAtivo() { return ativo; }
    public void setAtivo(boolean ativo) { this.ativo = ativo; }
}