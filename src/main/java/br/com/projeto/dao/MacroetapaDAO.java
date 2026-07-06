package br.com.projeto.dao;

import java.util.ArrayList;
import java.util.List;
import br.com.projeto.model.Macroetapa;

public class MacroetapaDAO {
    public List<Macroetapa> listarPorProjeto(int projetoId) {
        List<Macroetapa> lista = new ArrayList<>();
        lista.add(new Macroetapa("01", "Planejamento e Levantamento de Requisitos"));
        lista.add(new Macroetapa("02", "Aquisição de Insumos e Infraestrutura"));
        lista.add(new Macroetapa("03", "Desenvolvimento e Testes do Sistema"));
        return lista;
    }
    public boolean salvar(Macroetapa m) { return true; }
}