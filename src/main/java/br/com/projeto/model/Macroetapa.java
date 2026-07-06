package br.com.projeto.model;

public class Macroetapa {
    private int id;
    private int projetoId;
    private String numero;
    private String descricao;

    public Macroetapa() {}
    public Macroetapa(String numero, String descricao) {
        this.numero = numero;
        this.descricao = descricao;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getProjetoId() { return projetoId; }
    public void setProjetoId(int projetoId) { this.projetoId = projetoId; }
    public String getNumero() { return numero; }
    public void setNumero(String numero) { this.numero = numero; }
    public String getDescricao() { return descricao; }
    public void setDescricao(String descricao) { this.descricao = descricao; }
}