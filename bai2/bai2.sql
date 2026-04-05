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

create or replace function f_check_stock()
returns trigger as
$$
declare
    current_stock int;
begin
    select stock into current_stock
    from products
    where product_id = new.product_id;

    if current_stock is null then
        raise exception 'product not found';
    end if;

    if new.quantity > current_stock then
        raise exception 'not enough stock';
    end if;

    return new;
end;
$$ language plpgsql;

create trigger tg_check_stock
before insert on sales
for each row
execute function f_check_stock();

insert into products(name, stock) values ('sp1', 5);
insert into products(name, stock) values ('sp2', 2);

insert into sales(product_id, quantity) values (1, 3);
insert into sales(product_id, quantity) values (1, 10);

select * from products;
select * from sales;