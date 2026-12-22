
use student;
--1.Write a query to display the name(first name and last name) for those employees who gets more salary than 
--the employee whose ID is 103.
select employee_id,first_name +'  '+last_name 'Full Name',salary from employees where SALARY>
(select salary from employees where EMPLOYEE_ID=103)

--2.Write a query to display the name(first name and last name),salry,department id, job id for those employees 
--who works in the same designation as the employee works whose id is 169.

select FIRST_NAME,LAST_NAME,SALARY,JOB_ID,DEPARTMENT_ID from employees where DEPARTMENT_ID in( select department_id from employees where EMPLOYEE_ID =169)

--3.Write a query to diplay the name(first name and last name),salary ,department id for those employees who 
--earn such amount of salary which is the smallest salary of any of the departments.


---4.Write a query to dispaly the employee id, employee name (first name and last name) for all employees who 
---earn more than the average salary.
select employee_id,first_name+'  '+last_name as Employee_Name ,salary from employees where salary>
(select avg(salary) from employees)

---5.Write a query to display the employee name(first name and last name),employee id and salary of all employees
---who report to Payam.

---6.Write a query to display the department number, name (first name and last name),job and department for all
---employees in the Finance department.
select e.department_id,e.first_name,e.last_name,e.job_id,d.department_name
from employees e
join
departments d on
d.DEPARTMENT_ID=e.DEPARTMENT_ID where d.DEPARTMENT_ID =
(select DEPARTMENT_ID  from departments where DEPARTMENT_NAME='Finance')

--7.Write a query to display all the information of an employee whose salary and reporting person id is 3000
--and 121 respectively.
select * from employees where EMPLOYEE_ID=121 ;


--8.Display all the information of an employee whose id is any of the number 134, 159 and 183
select * from employees where EMPLOYEE_ID in(139,159,183) 

--9.Write a query to display all the information of the employees whose salary is within the 
--range 1000 and 3000.
select * from employees;

--10)Write a query to display all the information  of the employee whose salary is 
--   within the range of smallest salary and 2500
select *from employees where SALARY between (select min(salary) from employees) and 2500;



--11)Write a query to display all the infromation of the employee who does not work in 
--   those departments where some employees works whose manager id whithin the range 100 and 200
--   department_id
select department_id from employees where MANAGER_ID between 100 and 200;

select *from employees where DEPARTMENT_ID  in 
(select distinct department_id from employees where MANAGER_ID between 100 and 200);

select  distinct(DEPARTMENT_ID) from employees;



'########'
----12)Write a query to display all the information for those  employees  whose id who earn 
----   the second highest salary
select * from employees order by SALARY desc OFFSET 1 ROW FETCH NEXT 1 ROW ONLY;
/*
  * Orders employees by salary (highest first).
  * Skips the first(highest)salary (OFFSET 1 ROW)
  * Fetches only one row (FETCH NEXT 1 ROW ONLY).
*/
select * from employees order by SALARY desc OFFSET 0 ROW FETCH NEXT 1 ROW ONLY;
SELECT * FROM EMPLOYEES ORDER BY SALARY DESC OFFSET 1 ROW FETCH NEXT 3 ROW ONLY;





---13)Write a query to display the  employee anme (first name and last name)and 
---   hiredate  for  all employees in the same department as Clara.Exclude Clara.
select first_name from employees order  by FIRST_NAME;
select first_name,last_name ,hire_date from employees where DEPARTMENT_ID =
 (select department_id from employees where FIRST_NAME='Clara') and FIRST_NAME !='Clara';





---14) Write a query to display the employee number and name (first name and last name)
---    for all employees who work in a department with any employee whose name contains T.
select First_name ,Last_name ,employee_id from employees where DEPARTMENT_ID in
( select distinct DEPARTMENT_ID from employees where first_name like '%T%' or LAST_NAME like '%T%'); 




---15)Write a query to display the employee number ,name (first_name and las_name ),and salary for all employees
---   who  earn more than the average salary  and who work in a department with any employee with  a J in their name
 select Employee_id,first_name,Last_name , salary from employees where SALARY>
 (select avg(salary)from employees where FIRST_NAME like '%j%' or last_name like '%j%')





 ---16)Display the employee name (first name and last name),employee id,and job title for all employee  whose
--    department location is Toronto.


select e.employee_id,e.first_name+ '  '+e.last_name as Employee_name ,j.job_title
from employees e
join
jobs j on
j.JOB_ID=e.JOB_ID where e.DEPARTMENT_ID=(
select department_id from departments where LOCATION_ID=(select location_id from locations where CITY='Toronto')
)
 -----------------using join-------department_id------------------
 select  e.employee_id,e.first_name,e.last_name,e.job_id, d. department_name 
 from employees e
 join
 departments d on
 d.DEPARTMENT_ID=e.DEPARTMENT_ID where d.DEPARTMENT_ID in(select department_id from departments where location_id =
    (
     select location_id from locations where CITY='Toronto'
    )
 )
 --------------------or -------------location_id-----------------------------------

 
  select  e.employee_id,e.first_name,e.last_name,e.job_id, d. department_name 
 from employees e
 join
 departments d on
 d.DEPARTMENT_ID=e.DEPARTMENT_ID where d.LOCATION_ID in
    (
     select location_id from locations where CITY='Toronto'
    )



     ---17)Write a query to dispaly the employee number, name(first name last name) and job
 ---title for all employees  whose salary is samaller than any salary of those employees whose
 -- job title is MK_MAN
select employee_id from job_history where JOB_ID=' MK_MAN'

select E.employee_id,E.first_name,E.last_name,J.JOB_TITLE
FROM employees E
JOIN
jobs J ON
J.JOB_ID=E.JOB_ID 
 where SALARY <any(select SALARY from employees where
JOB_ID='MK_MAN')



---18)Write a query to dispaly the employee number, name(first name and last name) and job title 
---for all employeesa whose salary is smaller than any salary of those employees whose job
---title is MK_MAN. Exclude Job  title MK_MAN.
select EMPLOYEE_ID, (FIRST_NAME+'  ' + LAST_NAME)AS FULL_NAME, JOB_ID FROM EMPLOYEES WHERE SALARY <
(SELECT SALARY FROM EMPLOYEES WHERE JOB_ID='MK_MAN') AND JOB_ID !='MK_MAN' 



---19)Write a query to display the employee number, name (first name and last name) and job
----title for all employees whose salary is more than any salry of hose employees whose job 
--title is PU_MAN. Exclude job title PU_MAN.
SELECT EMPLOYEE_ID,(FIRST_NAME+'  '+LAST_NAME)AS FULL_NAME, JOB_ID FROM EMPLOYEES 
WHERE SALARY>(SELECT SALARY FROM EMPLOYEES WHERE JOB_ID='PU_MAN') AND JOB_ID !='PU_MAN';




---20) Write a query to display the employee number,name(first name and last name)and job title for 
--all employees whose salary is more than any average salary of any department.

select e.employee_id,e.first_name,e.last_name ,d.department_id ,j.job_id
from employees e
join
departments d on
e.DEPARTMENT_ID=d.DEPARTMENT_ID
join
job_history j on
j.DEPARTMENT_ID=d.DEPARTMENT_ID
where SALARY<(select AVG(SALARY)from employees where
DEPARTMENT_ID= (select department_id from departments where DEPARTMENT_NAME='IT'))





---21)Write a query to display the employee name (first name and last name) and department 
---for all employees for any existence of those employees whose salary is more thane 3700.
select e.employee_id,e.first_name,e.last_name,e.SALARY ,d.DEPARTMENT_NAME 
from employees e
join
departments d on
e.DEPARTMENT_ID=d.DEPARTMENT_ID where SALARY> 3700;
------

   select * from employees;




-----22)Write a query to display the department id and the total salary for those departments
--which contains at least one employee.
select department_id, count(EMPLOYEE_ID)'Count_empoyee',sum(SALARY)'Total_salary' 
from employees group by DEPARTMENT_ID having count(employee_id)>1;




--23)Write a query to display the employee_id, name (first name and last name)  and the job id column with a modified title SALESMAN
--for those employees whose job title is ST_MAN and DEVELOPER  for whose job tithle is IT_PROG
select e.employee_id ,e.first_name,e.last_name,j.job_id as SALESMAN
from employees e
join
job_history j on
e.EMPLOYEE_ID=j.EMPLOYEE_ID where j.JOB_ID in('IT_PROG','ST_MAN','DEVELOPER')






---24)Write a query  to display the employee id,name (first name and last name) ,salary
--and the salaryStatus column with a title HIGH and LOW  respectively for those employees whose
--salary is more than and less than the average salary of all employees.
create function fun_getSalary(@sal decimal(10,2))
returns varchar(50)
begin
declare @avgsal decimal(10,2)
declare @msg varchar(50)
select @avgsal =avg(salary)from employees
select @msg=case
when @avgsal >@sal then 'High'
when @avgsal<@sal then 'Low'
end
return @msg
end
select top 8 EMPLOYEE_ID,First_name,last_name ,salary,dbo.fun_getsal(salary)'Salary Status' from employees order by SALARY desc;

---------------------------------------------------------------------------------------------------------------

create table product_price 
(
 Sec_id varchar(40) primary key,
 Prc_date date,
 Mkt_Price decimal(10,2),
 Currency varchar(50) ,
 Pricing_factor decimal(10,2)

);
insert into product_price values
('HDFC305','2013-07-15',1187.15,'INR',1),
('HUL109','2013-03-23',20,'USD',100),
('ICIC201','2012-06-24',50,'GBP',150),
('INC501','2011-01-10',15,'SGD',50),
('INF409','2012-04-01',25,'USD',100),
('MAR408','2009-07-05',1257.30,'PKR',0.7),
('RAN208','2008-05-11',112,'CHF',80),
('TCS103','2007-09-05',114,'AUD',90),
('WIP309','2008-10-05',120,'AUD',90);


---From the product_price table,write and SQL query to Find the total and average market price for each currency where 
---the average market price is greater  than 100 ,and the currency is in INR or AUD.
SELECT * FROM PRODUCT_PRICE;
select ( CURRENCY), sum(mkt_price)'TOTAL PRICE',avg(mkt_price)AS AVERAGE_PRICE from product_price
where Currency in('USD','INR')
group by Currency having avg(mkt_price)>100;