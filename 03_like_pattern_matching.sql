create database jdv_student;
use jdv_student;
create table jdv_student.dbo.employee
(
id int,
first_name varchar (50) not null,
department varchar(50) not null,
city varchar(50) not null default('kolkata') ,
salary decimal(10,2) constraint sa_check check (salary between 10000 and 1000000),
country varchar(20) constraint ck_country check(country ='INDIA')

);
alter table jdv_student.dbo.employee alter column id int not null;
alter table jdv_student.dbo .employee add id int primary key;
truncate table jdv_student.dbo.employee;
insert into  jdv_student.dbo.employee values(1,'Rohit', 'IT',default, 10000,'india');
insert into jdv_student.dbo.employee values(2 ,'Fajel','Excel',default,15000,'INDIA');
insert into  jdv_student.dbo.employee values(3,'hrituraj', 'Animation',default, 10000,'india');
insert into jdv_student.dbo.employee values(4 ,'Kunal','Excel',default,16000,'INDIA');
insert into  jdv_student.dbo.employee values(6,'Rohit', 'IT',default, 17000,'india');
insert into jdv_student.dbo.employee values(7 ,'Fajel','Excel',default,102000,'INDIA');
insert into  jdv_student.dbo.employee values(8,'amit', 'IT',default, 17000,'india');
insert into jdv_student.dbo.employee values(9 ,'suja','Excel',default,102000,'INDIA');


select *from jdv_student.dbo.employee;
alter table jdv_student.dbo.employee add constraint pK_id444 primary key(id);

select * from  jdv_student.dbo.employee where firs_name like '[adk]%' order by firs_name;
select *from jdv_student.dbo.employee where firs_name not like '[ku]' order by firs_name;
select* from jdv_student.dbo.employee where firs_name like '[^a]';
-----------------------------------------------------------------------------
select *from jdv_student .dbo.employee where firs_name like '[a-z]%' order by id;
---------------------------------ORDER BY--------------------------------
select *from jdv_student.dbo.employee where salary>15000 order by firs_name;

select  department, city ,salary ,id from jdv_student.dbo.employee order by  salary;
 select top 5 percent *from employee order by  salary desc;
 -------------------------------------
 select top 5 *from jdv_student.dbo.employee;
 -------------------sub query  ----------------------------------------------
 select *from employee where salary=(select max(salary) from jdv_student.dbo.employee);
