create database clinica
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

use clinica;

create table pacientes(
	id int not null auto_increment,
    nome varchar(40),
    nascimento date,
    sexo enum('M','F'),
    peso decimal(5,2),
    nacionalidade varchar(20) default 'Brasil',
    primary key (id)
);

create table consultas(
	idconsulta int not null auto_increment,
    especialidade varchar(30) not null,
    descricao varchar(50) not null,
    valor decimal(6,2) not null,
    data_consulta date,
    primary key (idconsulta)
);

describe consultas;

describe pacientes;

alter table pacientes add consulta_agendada int;

alter table pacientes
add foreign key(consulta_agendada)
references consultas(idconsulta);

insert into consultas(especialidade, descricao, valor, data_consulta)
values("Cardiologia", "Avaliação de dor no peito e realização de eletrocardiograma", 350, "2026-01-15");

insert into pacientes(nome, nascimento, sexo, peso)
values("Lucas","2007-03-26", "M", 65);

insert into consultas(especialidade, descricao, valor, data_consulta)
values("Dermatologia", "Análise de manchas na pele", 280, "2026-02-03");

insert into pacientes(nome, nascimento, sexo, peso)
values("Nicole","2006-08-16", "F", 57);

insert into pacientes(nome, nascimento, sexo, peso)
values("Murilo","2009-01-9", "M", 72);

SELECT * FROM consultas;
SELECT * FROM pacientes;

update pacientes set 
nacionalidade = "Canadense"
where id = 2;

update consultas set 
especialidade = "Odontologia"
where idconsulta = 2;

update consultas set 
descricao = "Limpeza dental, remoção de tártaro e avaliação geral da saúde bucal."
where idconsulta = 2;

delete from pacientes where id = 4;

select nome, peso from pacientes where peso < 60;
select nome, nacionalidade from pacientes where nacionalidade != "Brasil";
select especialidade, valor from consultas where valor > 300




