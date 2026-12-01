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
--Q26. Assign each employee to a department by creating a "department_id" column in "employees" and making it a foreign key referencing "departments".department_id.

alter table sales.employees
add department_id int references departments(department_id)
--=====================================================
--Q27. Retrieve all employees with their department names (Use INNER JOIN).

--select * from sales.employees
--select * from departments
--------
select e.* , d.department_name
from sales.employees e 
inner join departments d
on d.department_id = e.department_id
--=====================================================
--Q28. Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).

--select * from sales.employees
--select * from departments
------
select *
from sales.employees e left join departments d
on d.department_id = e.department_id
where d.department_id is null           -- ->i don't know -> asked cloud why :) ومازلت مش مقتنعة
--=====================================================

