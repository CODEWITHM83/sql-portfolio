create database student;
create table student.dbo.employee
(
id int primary key,
First_name varchar(50) not null,
Last_name varchar(50) not null,
phone_Number bigint unique,
email varchar(50) ,
salary decimal(10,2) check(salary>0 and salary<100000),
deparment_id int,
job_role varchar(50) not null,
hire_date datetime default getdate(),
manager_id int
);
----------------------------------------------------------
create table student.dbo.department
(
id int primary key,
Name varchar(50) not null,
manager_id int,
location_id int
);
--------------------------------------------------------
create table student.dbo.location
(
id int primary key,
addressline1 varchar(100) not null,
addressline2 varchar(200) not null,
sate varchar(100) not null,
country varchar (100),
pincode char(6)
);

---------------Foreign key --Employee----------------------------
alter table student.dbo.employee add foreign key (deparment_id)
references student.dbo.department(id);
---------------Foreign key -department-----------------------------
alter table student.dbo .department add foreign key(manager_id)
references student.dbo. employee(id);
--------------Foreign key --location ------------------
alter table student.dbo.department add foreign  key (location_id)
references student.dbo.location(id);