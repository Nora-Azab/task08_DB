--TO START:
--===========
--Q01. Create a new database named "CompanyDB."
--==============================================
create database CompanyDB
go
--==============================================
--Q02. Create a schema named "Sales" within the "CompanyDB" database.
use CompanyDB
go
create schema sales 
go
--==============================================
--Q03. 
/*
Create a table named "employees" with columns: 
		employee_id (INT) - use sequence instead of identity,
		first_name (VARCHAR),
		last_name (VARCHAR),
		salary (DECIMAL)
Within the "Sales" schema.
*/
create sequence sales.employee_id_seq
as int
start with 1
increment by 1
--------------
go
create table sales.employees
(
	employee_id int default(next value for sales.employee_id_seq),   
	first_name varchar(20),
	last_name varchar(20),
	salary decimal(10,2)	
)
--exec sp_help 'sales.employees'
--==============================================
--Q04. Alter the "employees" table to add a new column named "hire_date" with the data type DATE.
go
alter table sales.employees
--add hire_date datetime2
add hire_date date
go
--==============================================




