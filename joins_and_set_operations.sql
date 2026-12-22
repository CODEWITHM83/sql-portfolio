use mi;
create table studentinfo
(
studentId int primary key,
StudentName varchar(5) not null,
phoneNumber bigint constraint uk_phone unique,
Addres varchar(50) ,
cityName varchar(50) constraint df_city default('KOLKATA'),
country varchar(50) constraint ck_country check(country='INDIA')
);
alter table studentinfo drop column Addres ;
insert into studentinfo values(1,'Rohit',87645783265,default,'INDIA');
insert into studentinfo values(2,'Mohit',87345783265,default,'INDIA');
insert into studentinfo values(3,'Amit',82645783265,'Mumbi','INDIA');
insert into studentinfo values(4,'Kunal',87635783265,'chenni','INDIA');
insert into studentinfo values(5,'Sham',87645783215,'Mumbi','INDIA');

select*from studentinfo
select top 3* from studentinfo;
 select distinct cityName from studentinfo;
 select *from studentinfo order by StudentName desc;
 select count(studentId),cityname from studentinfo group by cityName order by cityName desc;
 -------------------------------------------------------------------------
 drop table studentinfo;
 create table studentinfo
(
studentId int primary key,
StudentName varchar(5) not null,
phoneNumber bigint constraint uk_phone unique,
Addres varchar(50) ,
cityName varchar(50) constraint df_city default('KOLKATA'),
country varchar(50) constraint ck_country check(country='INDIA')
);
alter table studentinfo drop constraint uk_phone;
alter table studentinfo drop column phoneNumber;
alter table studentinfo drop column Addres ;
insert into studentinfo values(1,'Rohit',default,'INDIA');
insert into studentinfo values(2,'Mohit',default,'INDIA');
insert into studentinfo values(3,'Amit','Mumbi','INDIA');
insert into studentinfo values(4,'Kunal','chenni','INDIA');
insert into studentinfo values(5,'Sham','Mumbi','INDIA');
drop table subject;
create table subject
(
subjectId int,
studentId int,
subjectName varchar(50),
StudentName varchar(5) not null
);

alter table subject drop column studentId;
insert into subject values(1,'Bengali','Kunal','Kolkata');
insert into subject values(2,'History','Ajoy','Mumbi');
insert into subject values(3,'Geography','Sham','Delhi');
insert into subject values(4,'Math','Amit','Kolkata');
insert into subject values(5,'Philosophy','Mithun','Chenni');
truncate table  subject;
alter table subject add city varchar(50);
select * from subject ;
------------------------------Union-------------------------------
select *from studentinfo
union select *from subject;
----------------interset----------------------------------------------
select *from studentinfo
interset select *from subject;
------------------Except-------------------------------------------
select* from studentinfo
except select *from subject
-------------------------------------------------------------------------
drop table studentinfo;
create table studentinfo
(
studentId int primary key,
StudentName varchar(5) not null,
phoneNumber bigint constraint uk_phone unique,

cityName varchar(50) constraint df_city default('KOLKATA'),
country varchar(50) constraint ck_country check(country='INDIA')
);
insert into studentinfo values(1,'Rohit',87645783265,default,'INDIA');
insert into studentinfo values(2,'Mohit',87345783265,default,'INDIA');
insert into studentinfo values(3,'Amit',82645783265,'Mumbi','INDIA');
insert into studentinfo values(4,'Kunal',87635783265,'chenni','INDIA');
insert into studentinfo values(5,'Sham',87645783215,'Mumbi','INDIA');

drop table subject;
create table subject
(
subjectId int,
studentId int,
subjectName varchar(50),
StudentName varchar(5) not null
);
alter table subject drop column studentId;
insert into subject values(1,'Bengali','Kunal','Kolkata');
insert into subject values(2,'History','Ajoy','Mumbi');
insert into subject values(3,'Geography','Sham','Delhi');
insert into subject values(4,'Math','Amit','Kolkata');
insert into subject values(5,'Philosophy','Mithun','Chenni');
alter table subject add city varchar(50);
select * from subject
---------------------------------inner join---------------------------------------
select subject.subjectId  ,studentinfo.StudentName
from subject
inner join
studentinfo on
subject.subjectId=studentinfo.studentId;
---------left join--------------------------------------
select subject.subjectId,studentinfo.studentId
from subject
left join
studentinfo on
subject.subjectId=studentinfo.studentId;
------------------right join----------------------------
select subject.subjectId,studentinfo.StudentName
from subject
right join
studentinfo on
subject.subjectId=studentinfo.studentId
-------------full join------------------------------------
select subject.subjectId,studentinfo.StudentName
from subject
full outer join
studentinfo on
subject.subjectId=studentinfo.studentId
order by studentinfo.StudentName

-------------------------------------------------------------------------
--------------OR-----------------------------------
select studentinfo.studentId,subject.StudentName
from studentinfo
inner join 
subject on
studentinfo.studentId=subject.subjectId
order by subject.StudentName
--------------------------------------------
select studentinfo.studentId,subject.StudentName
from studentinfo
left join
subject on
studentinfo.studentId=subject.subjectId
order by subject.StudentName
------------------------------------------------------
select studentinfo.studentId,subject.StudentName
from studentinfo
right join
subject on
studentinfo.studentId=subject.subjectId

order by subject.StudentName;
--------------------------------------------------------------------
select studentinfo.studentId,subject.StudentName
from studentinfo
full outer join
subject on
studentinfo.studentId=subject.subjectId 

order by subject.StudentName
------------------------------------------------------------------------
use student;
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
insert into employee (id,First_name,Last_name,phone_Number,salary,deparment_id,job_role,hire_date,manager_id)
values(1,'Rohit','Kumar',128787357385,10000,11,'IT',default,12);
insert into employee (id,First_name,Last_name,phone_Number,salary,deparment_id,job_role,hire_date,manager_id)
values(2,'Kishor','Kumar',128787367385,10000,2,'IT',default,2);
insert into employee (id,First_name,Last_name,phone_Number,salary,deparment_id,job_role,hire_date,manager_id)
values(3,'Rohit','Kumar',128787354385,10000,3,'HR',default,3);
insert into employee (id,First_name,Last_name,phone_Number,salary,deparment_id,job_role,hire_date,manager_id)
values(4,'Rohit','Kumar',128787357785,10000,4,'IT',default,4);
insert into employee (id,First_name,Last_name,phone_Number,salary,deparment_id,job_role,hire_date,manager_id)
values(5,'Rohit','Kumar',128787357365,10000,5,'IT',default,5);
SELECT *FROM EMPLOYEE;
-----------------
create table student.dbo.department
(
id int primary key,
Name varchar(50) not null,
manager_id int,
location_id int
);
INSERT INTO  DEPARTMENT (ID,Name,MANAGER_ID,location_id)
VALUES(11,'IT',11,1);
INSERT INTO  DEPARTMENT (ID,Name,MANAGER_ID,location_id)
VALUES(2,'HR',2,2);
INSERT INTO  DEPARTMENT (ID,Name,MANAGER_ID,location_id)
VALUES(3,'IT',3,3);
INSERT INTO  DEPARTMENT (ID,Name,MANAGER_ID,location_id)
VALUES(4,'IT',4,4);
INSERT INTO  DEPARTMENT (ID,Name,MANAGER_ID,location_id)
VALUES(5,'IT',5,5);
------------------------------
drop table location;
create table student.dbo.location
(
id int primary key,
addressline1 varchar(100) not null,
addressline2 varchar(200) not null,
sate varchar(100) not null,
country varchar (100),
pincode char(6)
);
INSERT INTO LOCATION(ID,addressline1,addressline2,sate,country,pincode)
VALUES(1,'KOLKATA','JAYNAGAR','SOUTH 23 PGS','INDIA',743372);
INSERT INTO LOCATION(ID,ADDRESSLINE1,addressline2,SATE,COUNTRY,PINCODE)
VALUES(2,'MUMBAI','ANDHARI','MAHARASTRA','INDIA',100230);
INSERT INTO LOCATION(iD,ADDRESSLINE1,ADDRESSLINE2,SATE, COUNTRY,PINCODE)
VALUES(3,'KOLKATA','ARUNNAGAR,','SOUTH 34 PGS','INDIA',743372);
------------------INNER JOIN-------------------------------------------
SELECT *from employee;
select*from department;
select*from location;
select first_name,last_name, hire_date,name,addressline1,addressline2,sate,country
from department
inner join
employee on
employee.deparment_id=department.id
inner join
location on
department.location_id=location.id where department.Name='it';
-------------------------------------------------------------------------
select first_name,last_name, hire_date,name,addressline1,addressline2,sate,country
from department
inner join
employee on
employee.deparment_id=department.id
inner join
location on
department.location_id=location.id where location.addressline1='Kolkata';

------------------foregin key-------------------------------------
alter table employee add foreign key (deparment_id)
references
department(id);
alter table employee drop constraint [FK__employee__deparm__1DB06A4F];
------------------------
alter table department add foreign key(location_id)
references location(id);
alter table department drop constraint FK__departmen__locat__1EA48E88;


