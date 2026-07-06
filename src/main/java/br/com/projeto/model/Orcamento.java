package br.com.projeto.model;

public class Orcamento {
    private int id;
    private int projetoId;
    private String itemInsumo;
    private int quantidade;
    private double valorUnitario;

    public Orcamento() {}

    public Orcamento(String itemInsumo, int quantidade, double valorUnitario) {
        this.itemInsumo = itemInsumo;
        this.quantidade = quantidade;
        this.valorUnitario = valorUnitario;
    }

    // Getters e Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getProjetoId() { return projetoId; }
    public void setProjetoId(int projetoId) { this.projetoId = projetoId; }
    public String getItemInsumo() { return itemInsumo; }
    public void setItemInsumo(String itemInsumo) { this.itemInsumo = itemInsumo; }
    public int getQuantidade() { return quantidade; }
    public void setQuantidade(int quantidade) { this.quantidade = quantidade; }
    public double getValorUnitario() { return valorUnitario; }
    public void setValorUnitario(double valorUnitario) { this.valorUnitario = valorUnitario; }
}