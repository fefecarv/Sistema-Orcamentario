package br.com.projeto.dao;

import java.util.ArrayList;
import java.util.List;
import br.com.projeto.model.Financiador;

public class FinanciadorDAO {
    public List<Financiador> listarFinanciadores() {
        List<Financiador> lista = new ArrayList<>();
        lista.add(new Financiador("IFBA - Campus Salvador"));
        lista.add(new Financiador("FAPESB"));
        lista.add(new Financiador("CNPq"));
        return lista;
    }
    public boolean salvar(Financiador f) { return true; }
}