
create table motorista(
id int  not null auto_increment,
nome varchar(45),
fone varchar(45),

constraint pkid primary key (id));
show tables;


create table cliente(
id int not null auto_increment,
nome varchar(45),
fone varchar(45),
endereco varchar(45),

constraint pkid primary key (id));

create table veculo(
id int not null auto_increment,
placa varchar(45),
modelo varchar(45),
cor varchar(45),
ano int,
idmotorista int,

constraint pkid primary key (id),
constraint fkidmotorista foreign key (idmotorista) references motorista(id));

create table viagem (
id int not null auto_increment,
dataviagem date,
horarioviagem time,
valor float,
origem varchar(45),
destino varchar(45),
idcliente int not null,
idmotorista int not null,


constraint pkid primary key (id) ,
constraint fkcliente foreign key (idmotorista) references motorista (id),
constraint fkmotorista foreign key (idcliente) references cliente (id));

insert into motorista (id,nome, fone) values (1, 'Maria Regina', '3298532-0102');
insert into motorista (id,nome, fone) values (2, 'Reinaldo', '3298532-0110');
insert into motorista (id,nome, fone) values (3, 'Paulo', '3298532-0150');
insert into motorista (id,nome, fone) values (4, 'Adonis Creed', '3298532-4040');
insert into motorista (id,nome, fone) values (5, 'Peter Parker', '3298532-5050');
insert into motorista (id,nome, fone) values (6, 'Apolo Creed', '3298532-3535');
insert into motorista (id,nome, fone) values (7, 'Rocky Balboa', '3298532-8909');
insert into motorista (id,nome, fone) values (8, 'Carlos Marques', '3298532-4985');
insert into motorista (id,nome, fone) values (9, 'Michael Jackson', '3298532-5060');
insert into motorista (id,nome, fone) values (10, 'Cristiano Ronaldo', '3298532-2030');

select*from motorista;

insert into  cliente (id, nome, fone, endereco) values (1, 'Bill Gates', '32-2020202020', 'Rua de cima');
insert into  cliente (id, nome, fone, endereco) values (2, 'Albert Einstein', '32-243420202020', 'Rua da direita');
insert into  cliente (id, nome, fone, endereco) values (3, 'Paulo Silva', '32-20343432020', 'Rua da esquerda');
insert into  cliente (id, nome, fone, endereco) values (4, 'Thomas Garcia', '32-2024343434020', 'Rua de baixo');
insert into  cliente (id, nome, fone, endereco) values (5, 'Yuri Campos', '32-20202505656500', 'Rua das flores');
insert into  cliente (id, nome, fone, endereco) values (6, 'Roberto Hugo', '32-202026565602020', 'Rua de sol');
insert into  cliente (id, nome, fone, endereco) values (7, 'Lady Gaga', '32-2020206565652020', 'Rua da arte');
insert into  cliente (id, nome, fone, endereco) values (8, 'Katy Perry', '32-202026565602020', 'Rua do sul');
insert into  cliente (id, nome, fone, endereco) values (9, 'Justin Biber', '32-202025454502020', 'Rua do norte');
insert into  cliente (id, nome, fone, endereco) values (10, 'Chris Brown', '32-2024340202020', 'Rua do leste');

insert into veculo (id, placa, modelo, cor, ano, idmotorista) values (1, 'PH-1888', 'MB2006', 'Vermelho', 2006, '6');
insert into veculo (id, placa, modelo, cor, ano, idmotorista) values (2, 'PH-1945', 'MB2001', 'Azul', 2001, '2');
insert into veculo (id, placa, modelo, cor, ano, idmotorista) values (3, 'PH-8888', 'MB2002', 'Amarelo', 2002, '8');
insert into veculo (id, placa, modelo, cor, ano, idmotorista) values (4, 'PH-9999', 'MB2005', 'Prata', 2005, '10');
insert into veculo (id, placa, modelo, cor, ano, idmotorista) values (5, 'PH-1888', 'MB2007', 'Branco', 2007, '1');


insert into viagem (id, dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista) values (1, '2024-06-01', '08:00:00', 540.00, 'muriaé', 'Belo Horizonte', 1, 2);
insert into viagem (id, dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista) values (2, '2022-12-10', '08:21:45', 150.00, 'muriaé', 'Rio de Janeiro', 7, 5);
insert into viagem (id, dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista) values (3, '2023-10-12', '08:35:10', 350.00, 'muriaé', 'balneário camboriú', 3, 6);
insert into viagem (id, dataviagem, horarioviagem, valor, origem, destino, idcliente, idmotorista) values (4, '2025-11-21', '08:55:50', 540.00, 'muriaé', 'florianópolis', 5, 7);




