DROP DATABASE IF EXISTS ifinance;

create database ifinance
character set utf8mb4
collate utf8mb4_unicode_ci;

use ifinance;

create table perfil_acesso (
    id int auto_increment primary key,
    nome enum('COORDENADOR', 'ADMINISTRADOR') not null default 'COORDENADOR'
);

create table usuario (
    id int auto_increment primary key,
    perfil_id int not null, 
    nome varchar(150) not null,
    email varchar(150) not null unique,
    senha_hash varchar(255) not null,
    status_usuario enum('ATIVO', 'INATIVO') not null default 'ATIVO',
    constraint fk_usuario_perfil foreign key (perfil_id) references perfil_acesso(id) 
);

create table projeto (
    id int auto_increment primary key,
    coordenador_id int not null,
    titulo varchar(255) not null,
    status_projeto enum('PENDENTE', 'APROVADO', 'REPROVADO', 'FINALIZADO') not null default 'PENDENTE',
    descricao varchar(255) not null,
    duracao int not null,
    constraint fk_projeto_coordenador foreign key (coordenador_id) references usuario(id)
);

create table financiador (
    id int auto_increment primary key,
    nome enum('EMPRESA', 'EMBRAPII', 'FOMENTO (LC/SEBRAE/ETC)', 'IFBA') not null,
    investimento decimal(14,4) not null
);

create table macroetapa (
    id int auto_increment primary key,
    projeto_id int not null,
    numero varchar(20) not null,
    descricao varchar(255),
    duracao int not null, /* meses de duração */
    constraint fk_macroetapa_projeto foreign key (projeto_id) references projeto(id) on delete cascade,
    constraint uk_macroetapa_projeto_numero unique (projeto_id, numero)
);

create table item (
    id int auto_increment primary key,
    nome varchar(150) not null,
    ativo boolean not null default true
);

create table rubrica (
	id int auto_increment primary key,
	categoria enum('RH', 'SERVICO TERCEIRO PJ', 'SERVICO TERCEIRO PF', 'MATERIAIS', 'DIARIAS', 'PASSAGENS', 'SUPORTE OPERACIONAL', 'CONTRAPARTIDA') not null,
    fk_item int not null,
    constraint fk_rubrica_item foreign key (fk_item) references item(id)
 );

create table item_orcamento (
    id int auto_increment primary key,
    macroetapa_id int not null,
    fk_item_id int not null,
    financiador_id int not null,
    quantidade decimal(10,2) not null default 1,
    valor_unitario decimal(14,4) not null,
    valor_total decimal(14,4) not null,
    constraint fk_item_macroetapa foreign key (macroetapa_id) references macroetapa(id) on delete cascade,
    constraint fk_item foreign key (fk_item_id) references item(id),
    constraint fk_item_financiador foreign key (financiador_id) references financiador(id)
);
