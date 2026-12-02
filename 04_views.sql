-- 4.1

create view vwProdutosAtivos as
select p.Codigo, p.Descricao, c.Nome as Categoria, p.ValorVenda, p.Estoque
from Produtos p
inner join Categorias c on p.CategoriaId = c.Codigo
where p.Ativo = 1;

-- 4.2
create or replace view vwResumoClientes as
select c.Codigo, 
       c.Nome,
       count(v.Codigo) as QuantidadeCompras,
       coalesce(sum(v.Quantidade * v.ValorVenda), 0) as TotalGasto,
       max(v.DataVenda) as DataUltimaCompra,
       case 
           when ifnull(sum(v.Quantidade * v.ValorVenda), 0) = 0 then 'Sem Compras'
           when ifnull(sum(v.Quantidade * v.ValorVenda), 0) < 300 then 'Bronze'
           when ifnull(sum(v.Quantidade * v.ValorVenda), 0) < 700 then 'Prata'
           else 'Ouro'
       end as Perfil
from Clientes c
left join Vendas v on c.Codigo = v.Cliente
group by c.Codigo, c.Nome;

-- 4.3
select * 
from vwResumoClientes
where Perfil = 'Ouro';

use MundoPet;