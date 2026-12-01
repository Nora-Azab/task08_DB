--JOIN-RELATED EXERCISES
--===========================
--Q25. 
/*
Create a new table named "departments" with columns:
		department_id (Primary Key, INT),
		department_name (VARCHAR),
		manager_id (INT, references "employees".employee_id).
*/
create table departments
(
	department_id int primary key,
	department_name varchar(50),
	manager_id int references sales.employees(employee_id)
)
-------
/*
--first we must make employee_id -> pk
alter table sales.employees
add constraint PK_employee_id
primary key (employee_id)
--------
--but first -> make employee_id not nullable
alter table sales.employees
alter column employee_id int not null 
--------
--في بالفعل داتا دخلت مش يونيك فهحذف الجدول كله
drop table sales.employees
--------
*/
--=====================================================


