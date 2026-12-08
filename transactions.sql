use pizzaria;
show tables;

select @@autocommit;
set @@autocommit = off;
select @@autocommit;

create table dados_clientes
select cliente_id, nome, logradouro
from clientes;

select * from dados_clientes;
describe dados_clientes;

alter table dados_clientes modify cliente_id integer not null primary key auto_increment;

describe dados_clientes;

start transaction;
	delete from dados_clientes;
	insert into dados_clientes values
		(101,"Joaquin da silva","Rua doa Alecrins"),
		(102,"Susana Aguiar","Praça Machado de Assis");
	select * from dados_clientes;
rollback;

select * from dados_clientes;

start transaction;
	delete from dados_clientes;
	insert into dados_clientes values
		(101,"Joaquin da silva","Rua doa Alecrins"),
		(102,"Susana Aguiar","Praça Machado de Assis");
	select * from dados_clientes;
commit;

select * from dados_clientes;

drop procedure if exists insere_dados;
delimiter //
create procedure insere_dados()
	begin
	declare erro_sql tinyint default false;
	declare continue handler for sqlexception set erro_sql = true;
	start transaction;
		insert into dados_clientes values (103, "Mariana Oliveira", "Av. Getulio Vargas");
		insert into dados_clientes values (104, "Paola Gimenes", "Av. Getulio Vargas");
		insert into dados_clientes values (104, "Mariana Martins", "Av. Getulio Vargas");
		insert into dados_clientes values (105, "Paloma Vieira", "Av. Getulio Vargas");
		if erro_sql = false then
			commit;
			select 'Transação efetivada com sucesso' as Resultado;
		else
			rollback;
			select 'Erro na transação' as Resultado;
		end if;
end//
delimiter ;


call insere_dados();

select * from dados_clientes;

drop procedure if exists insere_dados;
delimiter //
create procedure insere_dados()
	begin
	declare erro_sql tinyint default false;
	declare continue handler for sqlexception set erro_sql = true;
	start transaction;
		insert into dados_clientes values (103, "Mariana Oliveira", "Av. Getulio Vargas");
		insert into dados_clientes values (104, "Paola Gimenes", "Av. Getulio Vargas");
		insert into dados_clientes values (105, "Mariana Martins", "Av. Getulio Vargas");
		insert into dados_clientes values (106, "Paloma Vieira", "Av. Getulio Vargas");
		if erro_sql = false then
			commit;
			select 'Transação efetivada com sucesso' as Resultado;
		else
			rollback;
			select 'Erro na transação' as Resultado;
		end if;
end//
delimiter ;

call insere_dados();

select * from dados_clientes;