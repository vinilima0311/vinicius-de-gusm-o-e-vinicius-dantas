-- 5.2

delimiter //

create trigger trg_Vendas_AfterInsert
after insert on Vendas
for each row
begin
    update Produtos 
    set Estoque = Estoque - new.Quantidade
    where Codigo = new.Produto;
end//

use MundoPet;