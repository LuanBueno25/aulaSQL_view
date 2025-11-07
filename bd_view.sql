# Contruindo uma VIEW
		-- create view <vw_nome_exibicao>
		-- as select <coluna>
		-- from <taela> where <condições>;

create database bd_view;

use bd_view;

create table funcionarios(
	cod int primary key auto_increment,
    nome varchar(255) not null,
    especialidade varchar(255) not null
);
-- describe funcionarios;

create table dependentes(
	cod int primary key auto_increment,
    nome varchar(255) not null,
    cod_func int not null,
    foreign key(cod_func) references funcionarios(cod)
);
-- describe dependentes;

insert into funcionarios(nome, especialidade)
values ('Luan', 'Engenheiro de Sotware'),
	   ('Victor', 'Médico'),
       ('Hugo', 'Dentista'),
       ('Pietro', 'YouTuber'),
       ('Alisson', 'Enfermeiro');
-- select * from funcionarios;

insert into dependentes(nome, cod_func)
values ('Pedro', 1),
	   ('Gabriel', 2),
       ('Luis', 3),
       ('Marco', 4),
       ('Murilo', 5);
-- select * from dependentes;

	# Criando uma view p/ funcionarios
create view vw_lista_funcionarios as
select cod, nome, especialidade
from funcionarios;

	# Executando uma view
select * from vw_lista_funcionarios;

	# Executando uma view c/ where p/ funcionarios (filtro)
select * from vw_lista_funcionarios
where cod = 1;

	# Criando um view p/ dependentes
create view vw_lista_dependentes as
select cod, nome, cod_func
from dependentes;

	# Executando uma view c/ where p/ dependentes (filtro)
select * from vw_lista_dependentes
where cod = 1;