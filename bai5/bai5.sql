create table employees (
    emp_id serial primary key,
    name varchar(50),
    position varchar(50)
);

create table employee_log (
    log_id serial primary key,
    emp_name varchar(50),
    action_time timestamp
);

create or replace function f_log_employee_update()
returns trigger as
$$
begin
    insert into employee_log(emp_name, action_time)
    values (new.name, now());
    return new;
end;
$$ language plpgsql;

create trigger tg_log_employee_update
after update on employees
for each row
execute function f_log_employee_update();

insert into employees(name, position) values ('nguyen van a', 'dev');
insert into employees(name, position) values ('tran thi b', 'tester');

update employees
set position = 'senior dev'
where emp_id = 1;

update employees
set name = 'tran thi c'
where emp_id = 2;

select * from employees;
select * from employee_log;