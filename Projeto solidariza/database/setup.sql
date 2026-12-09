
create database solidariza;
use solidariza;

-- Tabela Usuários
create table usuarios (
    id int auto_increment primary key,
    nome varchar(120) not null,
    email varchar(150) not null unique,
    senha varchar(255) not null,
    cep char(8) not null,
    logradouro varchar(150) not null,
    bairro varchar(100) not null,
    cidade varchar(100) not null,
    uf char(2) not null,
    nivel_acesso enum('doador', 'admin') default 'doador',
    data_cadastro datetime not null default current_timestamp
);




-- Tabela Campanhas
create table campanhas (
    id int auto_increment primary key,
    titulo varchar(150) not null,
    descricao text not null,
    status enum('ativa', 'encerrada') not null default 'ativa',
    data_criacao datetime not null default current_timestamp
);

-- Tabela Doações
create table doacoes (
    id int auto_increment primary key,
    usuario_id int not null,
    campanha_id int not null,
    item_descricao varchar(255) not null,
    quantidade int not null,
    status_logistica enum('pendente', 'aprovado', 'coletado') not null default 'pendente',
    data_registro datetime not null default current_timestamp,
    foreign key (usuario_id) references usuarios(id),
    foreign key (campanha_id) references campanhas(id)
);

select * from usuarios;
select * from campanhas;
select * from doacoes;
describe usuarios;

-- Cadastrando as campanhas:
insert into campanhas (titulo, descricao, status) values
('Campanha do agasalho', 'Arrecadação de roupas de inverno, cobertores e calçados em bom estado para famílias em situação de vulnerabilidades.', 'ativa'),
('Cesta básica solidária', 'Doe alimentos não perecíveis e itens de higiene para montagem de cestas destinadas a comunidade local.', 'ativa'),
('Móveis que transformam', 'Doe móveis usados e eletrodomésticos em bom estado', 'ativa'),
('Campanha teste', 'teste de campanha', 'encerrada');



alter table usuarios add column cidade varchar(100);
alter table usuarios drop column localidade;

select id, titulo, descricao, status
from campanhas
where status = 'ativa'
order by id desc;

update `solidariza`.`usuarios` set `nivel_acesso` = 'admin' where(`id` = '1');
update campanhas set status = 'encerrada' where id = 4;


