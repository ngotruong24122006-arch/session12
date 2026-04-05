create table accounts (
    account_id serial primary key,
    account_name varchar(50),
    balance numeric
);

insert into accounts(account_name, balance) values ('a', 500);
insert into accounts(account_name, balance) values ('b', 300);

begin;

update accounts
set balance = balance - 100
where account_name = 'a' and balance >= 100;

update accounts
set balance = balance + 100
where account_name = 'b';

commit;

select * from accounts;

begin;

update accounts
set balance = balance - 1000
where account_name = 'a' and balance >= 1000;

update accounts
set balance = balance + 1000
where account_name = 'b';

rollback;

select * from accounts;