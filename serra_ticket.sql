drop database if EXISTS serraticket;

create database serraticket;



-- DDL

-- Autora: Michele Santos
create table local (
    id_local serial primary key,
    nome varchar(120) not null,
    endereco varchar(255) not null,
    cidade varchar(100) not null,
    estado char(2) not null
);

-- Autora: Michele Santos
create table evento (
    id_evento serial primary key,
    id_local int null,
    nome varchar(150) not null,
    data_hora timestamp not null,
    descricao varchar(500),
    constraint fk_evento_local foreign key (id_local) references local (id_local)
    on update cascade
    on delete set null
);

-- Autora: Michele Santos
create table setor (
    id_setor serial primary key,
    id_evento int not null,
    nome varchar(80) not null,
    capacidade int not null,
    constraint ck_setor_capacidade check (capacidade > 0),
    constraint uq_setor_evento_nome unique (id_evento, nome),
    constraint fk_setor_evento foreign key (id_evento) references evento (id_evento)
    on update cascade
    on delete cascade
);

-- Autora: Michele Santos
create table cupom (
	id_cupom serial primary key,
	desconto numeric (8,2) not null,
	codigo varchar (50)
	on delete set null
);

-- Autora: Michele Santos 
create table ingresso (
	id_ingresso serial primary key,
	tipo varchar (20) not null
);

-- Autor: Marcelo Pelegrino Corrêa
create table comprador (
	id_comprador serial primary key,
	nome varchar(100) not null,
	data_nascimento data not null,
	cpf char(11) not null unique,
	email varchar(150) not null unique
);

-- Autor: Marcelo Pelegrino Corrêa
create table lote (
	id_lote serial primary key,
	id_setor int not null,
	preco numeric(10, 2) not null check (preco >= 0),
	qtde_ingressos int not null check (qtde_ingressos > 0),
	data_inicio date not null,
	data_fim date not null check (data_fim >= data_inicio),
	numero int not null check (numero > 0),
	constraint fk_lot_setor foreign key (id_setor) references setor(id_setor)
);

--Autor: Breno Gonçalves Penna Bernardes Cardozo
create table historico_lote(
	id_historico_lote serial primary key,
	id_lote int not null,
	numero int not null check (numero > 0),
	preco numeric(10,2) not null check (preco>=0),
	qtde_ingressos int not null check (qtde_ingressos > 0),
	data_inicio date not null,
	data_fim date not null check (data_fim >= data_inicio),
	constraint fk_hist_lote foreign key (id_lote) references lote(id_lote)
);

-- Autor: Marcelo Pelegrino Corrêa
create table pedido (
	id_pedido serial primary key,
	id_comprador int not null,
	id_cupom int null,
	data_pedido TIMESTAMP not null default CURRENT_TIMESTAMP,
	constraint fk_pedido_comprador foreign key (id_comprador) references comprador(id_comprador),
	constraint fk_pedido_cupom foreign key (id_cupom) references cupon(id_cupom)
);

-- Autor: Marcelo Pelegrino Corrêa
create table ingresso_pedido (
	id_ingresso_pedido serial primary key,
	id_lote int not null,
	id_ingresso int not null,
	id_pedido int not null,
	id_setor int not null,
	preco_final numeric(10, 2) not null check (preco_final >= 0),
	assento int null check (assento > 0),
	check_in timestamp null,
	constraint fk_ingresso_pedido_lote foreign key (id_lote) references lote(id_lote),
	constraint fk_ingresso_pedido_ingresso foreign key (id_ingresso) references ingresso(id_ingresso),
	constraint fk_ingresso_pedido_pedido foreign key (id_pedido) references pedido(id_pedido),
	constraint fk_ingresso_pedido_setor foreign key (id_setor) references setor (id_setor)
);


--Popularização de tabelas


--Locais
--Autor: João Victor Peixoto Favero
update local
set endereco = 'Estr. União e Indústria, Itaipava',
	cidade = 'Petrópolis',
	estado = 'RJ',
	nome = 'Shopping Estação'
where id_local = 1;

--Autor: João Victor Peixoto Favero
update local
set endereco = 'Av. Barão do Rio Branco, Centro',
	cidade = 'Petrópolis',
	estado = 'RJ',
	nome = 'Catavento Festas'
where id_local = 2;

--Autor: João Victor Peixoto Favero
update local
set endereco = 'Av. Joaquim Rolla, Quitandinha',
	cidade = 'Petrópolis',
	estado = 'RJ',
	nome = 'Palácio Quitandinha'
where id_local = 3;


--Eventos
--Autor: João Victor Peixoto Favero
update evento
set nome = 'Festa Junina no Shopping',
    data_hora = '2027-07-15 14:00:00',
    descricao = 'Festa no shopping com shows ao vivo, área para crianças e venda de comidas tradicionais.'
where id = 1 and id_local = 1;

--Autor: João Victor Peixoto Favero
update evento
set nome = 'Festa de Comemoração de Natal',
    data_hora = '2026-12-26 18:30:00',
    descricao = 'Comemoração natalina com comida, brincadeiras e festas.'
where id = 2 and id_local = 2;

--Autor: João Victor Peixoto Favero
update evento
set nome = 'Festa de Ano Novo',
    data_hora = '2026-12-31 20:00:00',
    descricao = 'Festa de contagem regressiva para o Ano Novo, com uma área voltada mostrando uma retrospectiva do ano de 2026.'
where id = 3 and id_local = 3;


--Setores
--Autor: João Victor Peixoto Favero
update setor
set nome = 'Primeiro andar do Shopping',
    capacidade = 50
where id = 1 and id_evento = 1;

--Autor: João Victor Peixoto Favero
update setor
set nome = 'Casa de Festa',
    capacidade = 30
where id = 2 and id_evento = 2;

--Autor: João Victor Peixoto Favero
update setor
set nome = 'Palco Principal',
    capacidade = 40
where id = 3 and id_evento = 3;


--Cupons
--Autor: João Victor Peixoto Favero
update cupom
set desconto = 0.15,
    codigo = 'FESTAS15'
where id = 1;

--Autor: João Victor Peixoto Favero
update cupom
set desconto = 0.30,
    codigo = 'SPECIAL30'
where id = 2;

--Autor: João Victor Peixoto Favero
update cupom
set desconto = 0.40,
    codigo = 'ULTRA40'
where id = 2;


--ingresso
--Autor: Breno Gonçalves Penna Bernardes Cardozo
insert into ingresso (tipo) values
('inteira'),
('meia');


--lote
--Autor: Breno Gonçalves Penna Bernardes Cardozo
insert into lote (id_setor, numero, preco, qtde_ingressos, data_inicio, data_fim) values
(1, 1,  15.00, 25, '2027-06-01', '2027-06-08'),
(2, 1,  60.00, 15, '2026-12-01', '2026-12-13'),
(2, 2,  90.00, 15, '2026-12-14', '2026-12-26'),
(3, 1, 300.00, 20, '2026-12-01', '2026-12-16'),
(3, 2, 450.00, 20, '2026-12-17', '2026-12-31');


--historico_lote
--Autor: Breno Gonçalves Penna Bernardes Cardozo
--quarda no historico os lotes 1 aqueles ja passados(menos o primeiro evento que sera realizado no desafio)
insert into historico_lote (id_lote, numero, preco, qtde_ingressos, data_inicio, data_fim)
select id_lote, numero, preco, qtde_ingressos, data_inicio, data_fim from lote
where numero = 1 and id_setor = 2 or 3;
