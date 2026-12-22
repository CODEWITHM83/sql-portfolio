
 SELECT 
'Employee ID:',
[BusinessEntityID],
'Designation :',
[JobTitle]
FROM 
[AdventureWorks2022].
[HumanResources].[Employee]
-------------------------------------------------
SELECT 
'Employee ID: '+ convert(varchar(10),[BusinessEntityID])
+ ' Designation : ' + [JobTitle] as 'Employee Details'
FROM 
[AdventureWorks2022].
[HumanResources].[Employee]
--------------------
select
'Employee ID:'+ convert(varchar(10),[BusinessEntityID])
+'Designation:'+[JobTitle]as 'Employee Details'
FROM
[AdventureWorks2022].[HumanResources].[Employee]
----------------------------------------------------------------------------
use mi;
create table justudent
(
id int,
name varchar(50) not null,
Phone bigint constraint uk_id33 unique,
City varchar(50) constraint df_city default('KOLKATA'),
country varchar(50) constraint ck_country check(country='india')

);
----   ADD PRIMAY KEY---------------------------------------------------
alter table justudent alter column id int not null;
alter table justudent add constraint pk_id33 primary key (id);

alter table justudent add joining_date date;
alter table justudent add constraint def_date default (getdate()) for joining_date;
insert into justudent values(1,'Mithun',4362786453,default,'india',default);
insert into justudent values(2,'Amit',432786453,default,'india',default);
select * from justudent;
select *from justudent order by name desc;
select distinct city from justudent;
select top 3 * from justudent;
select count(id),city from justudent group by City;
update justudent set name='Rohit' where id=2;
select * into jubackup from justudent;
drop table justudent
select *from jubackup

select
'Employee ID:'+ convert(varchar(10),[BusinessEntityID])
+'Designation:'+[JobTitle]as 'Employee Details'
FROM
[AdventureWorks2022].[HumanResources].[Employee]

select 'Name'+name +'city'+city as 'Employee Details' 
from 
jubackup
select 'Employee Id:'+convert(varchar(10),id)+'name'+name+'city'+city as 'employee Details'
from 
jubackup;
select 'Employee id: '+  convert(varchar(10),id)+ 'name: ' +name+ 'Phonenumber: '
+convert(varchar(12),phone) + 'City: ' + 'Country:'+country as'Employee Details'
from jubackup;




