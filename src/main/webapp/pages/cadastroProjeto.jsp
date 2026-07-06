<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cadastrar Novo Projeto</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f6f9; padding: 40px; }
        .form-card { background: white; padding: 35px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.05); max-width: 600px; margin: 0 auto; }
        h2 { color: #007bff; margin-bottom: 20px; }
        label { font-weight: bold; color: #333; display: block; margin-top: 15px; }
        input[type="text"], textarea { width: 100%; padding: 12px; margin-top: 5px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        textarea { height: 120px; resize: vertical; }
        .actions { margin-top: 25px; display: flex; justify-content: space-between; }
        .btn-submit { padding: 12px 25px; background-color: #28a745; color: white; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; }
        .btn-submit:hover { background-color: #218838; }
        .btn-cancel { padding: 12px 25px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>

<div class="form-card">
    <h2>Novo Projeto de Orçamentação</h2>
    <p>Preencha os dados abaixo para salvar o registro no banco de dados.</p>

    <form action="../CadastrarProjeto" method="POST">
        <label for="titulo">Título do Projeto:</label>
        <input type="text" id="titulo" name="titulo" placeholder="Ex: Expansão de Infraestrutura de Rede" required>

        <label for="descricao">Descrição Detalhada:</label>
        <textarea id="descricao" name="descricao" placeholder="Descreva os objetivos e escopo do orçamento..." required></textarea>

        <div class="actions">
            <a href="listaProjetos.jsp" class="btn-cancel">Cancelar</a>
            <button type="submit" class="btn-submit">Gravar no Banco</button>
        </div>
    </form>
</div>

</body>
</html>