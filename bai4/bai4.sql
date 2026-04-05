create table products (
    product_id serial primary key,
    name varchar(50),
    price numeric
);

create table orders (
    order_id serial primary key,
    product_id int references products(product_id),
    quantity int,
    total_amount numeric
);

create or replace function f_calculate_total_amount()
returns trigger as
$$
declare
    p_price numeric;
begin
    select price into p_price
    from products
    where product_id = new.product_id;

    if p_price is null then
        raise exception 'product not found';
    end if;

    new.total_amount := new.quantity * p_price;

    return new;
end;
$$ language plpgsql;

create trigger tg_calculate_total_amount
before insert on orders
for each row
execute function f_calculate_total_amount();

insert into products(name, price) values ('sp1', 100);
insert into products(name, price) values ('sp2', 200);

insert into orders(product_id, quantity) values (1, 2);
insert into orders(product_id, quantity) values (2, 3);

select * from orders;