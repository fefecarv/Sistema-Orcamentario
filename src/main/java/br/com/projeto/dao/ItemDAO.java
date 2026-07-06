package br.com.projeto.dao;

import java.util.ArrayList;
import java.util.List;
import br.com.projeto.model.Item;

public class ItemDAO {
    public List<Item> listarItensDisponiveis() {
        List<Item> lista = new ArrayList<>();
        lista.add(new Item("Serviço de Terceiro - Nuvem Cloud"));
        lista.add(new Item("Equipamento de Informática - Notebook"));
        lista.add(new Item("Material de Consumo"));
        return lista;
    }
    public boolean salvar(Item i) { return true; }
}