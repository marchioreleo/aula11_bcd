drop procedure if exists teste;
delimiter //
create procedure teste()
	begin
	declare erro_sql tinyint default false;
	declare continue handler for sqlexception set erro_sql = true;
	start transaction;
		insert into dados_clientes values (203, "Mariana Oliveira", "Av. Getulio Vargas");
		insert into dados_clientes values (204, "Paola Gimenes", "Av. Getulio Vargas");
		insert into dados_clientes values (205, "Mariana Martins", "Av. Getulio Vargas");
		insert into dados_clientes values (206, "Paloma Vieira", "Av. Getulio Vargas");
		
		--Vê se não tem IDs repetidos
        if erro_sql = false then
			commit;
			select 'Transação efetivada com sucesso' as Resultado;
		else
			rollback;
			select 'Erro na transação' as Resultado;
	    end if;
    end//
delimiter ;

--Chamar o procedimento
call teste();

--Ver os dados_clientes
select * from dados_clientes;