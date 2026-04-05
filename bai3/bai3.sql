create table products (
    product_id serial primary key,
    name varchar(50),
    stock int
);

create table sales (
    sale_id serial primary key,
    product_id int references products(product_id),
    quantity int
);

create or replace function f_update_stock_after_sale()
returns trigger as
$$
begin
    update products
    set stock = stock - new.quantity
    where product_id = new.product_id;

    return new;
end;
$$ language plpgsql;

create trigger tg_update_stock_after_sale
after insert on sales
for each row
execute function f_update_stock_after_sale();

insert into products(name, stock) values ('sp1', 10);
insert into products(name, stock) values ('sp2', 5);

insert into sales(product_id, quantity) values (1, 3);
insert into sales(product_id, quantity) values (2, 2);

select * from products;
select * from sales;