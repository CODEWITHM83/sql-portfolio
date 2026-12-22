use mi;
create table students
(
id int,
name varchar(50) not null,
rollNo int  not null,
class varchar(50)
);
alter table students alter column rollno int not null;
insert into students (id, name,rollNo,class)
values (1,'John Doe',101,'10th');
insert into students (id, name,rollNo,class)
values (2,'Jane Smith',102,'10th');
insert into students (id, name,rollNo,class)
values (3,'John Doe',101,'10th') ;
insert into students (id, name,rollNo,class)
values (4,'Sam Brown',103,'11th');
insert into students (id, name,rollNo,class)
values (5,'Jane Smith',102,'10th');
drop table students;
--Find Duplicate Records from Table based on Column
select * from students;
-----------------------
----------------employee table------------------------------------
create table employee
(
 id int,
 name varchar(50) not null,
 deptId int,
 Slary decimal(10,2),
 age int
);
insert into employee values(1,'Alice',1,60000, 25);
insert into employee values(2,'Bob',2,75000, 30);
insert into employee values(3,'Charlie',1,50000, 27);
insert into employee values(4,'David',3,90000, 35);
insert into employee values(5,'Eve',1,72000, 28);
-----------------Departments table-----------------------------------------------------------
create table department (
id int,
deptName varchar(50) 

);
insert into department values(1,'Engineering')
insert into department values(2,'Marketing');
insert into department values(3,'IT');

select  * from employee;
select * from department;
---Write a query to select all employees 
---Who work in the "Engineering" departement.
select name,deptName 
from employee e
join
department d on
d.id=e.deptId  where d.deptName ='Engineering';
----find the 3th highest salary


  
