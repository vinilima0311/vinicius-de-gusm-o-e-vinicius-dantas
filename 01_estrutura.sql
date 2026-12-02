-- 1.1
Create table Categorias (
	codigo int(3) primary key auto_increment,
    nome varchar(55) unique not null);
-- 1.2
alter table Produtos 
    add column CategoriaId int,
    add column Estoque int not null default 0,
    add constraint fk_produto_categoria foreign key (CategoriaId) references Categorias(Codigo);

-- 1.3
insert into Categorias (Nome) values
('Higiene e Limpeza'),
('Alimentação'),
('Acessórios'),
('Brinquedos'),
('Saúde e Bem-estar');

update Produtos set CategoriaId = 1 where Codigo in (1, 6, 7, 8);
update Produtos set CategoriaId = 2 where Codigo in (2, 3);
update Produtos set CategoriaId = 3 where Codigo in (4, 5);
update Produtos set CategoriaId = 4 where Codigo in (9, 10);
update Produtos set CategoriaId = 5 where Codigo = 11;
update Produtos set Estoque = 20;
update Produtos set Estoque = 3 where Codigo = 2;
update Produtos set Estoque = 0 where Codigo = 6;

-- 1.4
alter table Clientes add column CEP varchar(9);

update Clientes set CEP = '76281-560' where Codigo = 1;
update Clientes set CEP = '12121-022' where Codigo = 2;

use MundoPet;