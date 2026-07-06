package br.com.projeto.dao;

import java.util.ArrayList;
import java.util.List;
import br.com.projeto.model.Orcamento;

public class OrcamentoDAO {

    // Método simulado para retornar os itens de custo na apresentação
    public List<Orcamento> listarItensPorProjeto(int projetoId) {
        List<Orcamento> lista = new ArrayList<>();
        
        // Adicionando dados mockados simulando que vieram do banco para rechear a tela
        lista.add(new Orcamento("Servidor Cloud (AWS/Azure) - Anual", 1, 12000.00));
        lista.add(new Orcamento("Licenças de Software de Desenvolvimento", 5, 800.00));
        lista.add(new Orcamento("Notebooks p/ Equipe de Engenharia", 3, 4500.00));
        
        return lista;
    }

    public boolean salvarItem(Orcamento orcamento) {
        // Simula que salvou com sucesso no banco de dados
        return true;
    }
}