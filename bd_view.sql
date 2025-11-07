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
		
			# 1º Exemplo
	# Criando uma view p/ funcionarios
create view vw_lista_funcionarios as
select cod, nome, especialidade
from funcionarios;

	# Executando uma view (funcionarios)
select * from vw_lista_funcionarios;

	# Executando uma view c/ where p/ funcionarios (filtro)
select * from vw_lista_funcionarios
where cod = 1;

			# 2º Exemplo
	# Criando um view p/ dependentes
create view vw_lista_dependentes as
select cod, nome, cod_func
from dependentes;

	# Executando uma view (dependentes)
select * from vw_lista_dependentes;

	# Executando uma view c/ where p/ dependentes (filtro)
select * from vw_lista_dependentes
where cod = 1;

			# 3º Exemplo (Funcionario sem especialidade)
	# Criando view c/ filtro
create view vw_funcionario_sem_especialidade as
select cod, nome, especialidade
from funcionarios
where especialidade is null;
	
    # Executando a view do ex 3
select * from vw_funcionario_sem_especialidade;

			# 4º Exemplo (funcionario c/ nome iniciando por 'A')
	# Criando view p/ funcionarios com nome começando p 'A' c/ filtro
create view vw_funcionarios_por_letra_a as
select cod, nome, especialidade
from funcionarios
where nome like 'A%'; -- % Tudo o que iniciar com a letra 'A'

	# Executando a view (mostrar quem começa com 'A')
select * from vw_funcionarios_por_letra_a;

			# 5º Exemplo (funcionarios e dependentes)
	# Criando a view c/ Inner Join
create view vw_funcionarios_com_dependentes as
select func.nome as nome_Funcionario, depen.nome as nomeDependente
from funcionarios func
inner join dependentes depen
on func.cod = depen.cod;

	# Executando a view
select * from vw_funcionarios_com_dependentes;

			# 6º Exemplo (mostrar o num de dependentes por funcionarios)
	# Criando a view
create view vw_mostrar_num_dependentes_por_funcionario as
select func.nome as nomeFuncionario, count(depen.cod) as QTD_dependentes
from funcionarios func
inner join dependentes depen
on func.cod = depen.cod_func
group by func.nome;

	# Executando a view
select * from vw_mostrar_num_dependentes_por_funcionario;
						
                        