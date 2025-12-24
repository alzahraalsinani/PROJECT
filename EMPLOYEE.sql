select *
from Employee

select Fname, Lname, Salary, Dno
from Employee;

select Fname+ ' ' +Lname as full_name, (salary * 12 * 0.10) AS ANNUAL_COMM
from Employee;

select Dno,  
Fname+ ' ' +Lname as name from Employee
where Salary > 1000;

select Dno,
Fname+ ' ' +Lname as name from Employee
where Salary *12 > 10000;

select Fname+ ' ' +Lname as name,
Salary from Employee where Sex = 'F';

select*
from Employee
where Salary between 2000 and 5000;

select Fname+ ' ' +Lname as name, Salary FROM Employee
order by Salary desc;

select
max(Salary) as max_Salary,
min(Salary) as min_Salary, 
avg(Salary) as avg_Salary
from Employee;

select count(*) AS total_Employee
FROM Employee;

select*
from Employee
where Fname like 'A%';

----------------------------------------
insert into Employee (Fname, Lname, SSN, Bdate, Address, Sex, Salary, Superssn, Dno)
values ('Alzahra', 'Abdullah', 102677, '2003-01-22 00:00:00:00', '10 Saham.OMAN', 'F', 3000, 112233, 30);    

delete from Employee
where SSN = 102672;

insert into Employee (Fname, Lname, SSN, Bdate, Address, Sex, Salary, Superssn, Dno)
values ('Reem', 'Ali',  102660, '2003-01-22 00:00:00:00', '15 Saham.OMAN', 'F', NULL, 112233, 30); 

update Employee
set Salary = 3000 * 1.20
where SSN = 102677;

update Employee
set Salary = Salary* 1.05
where Dno = 30;

delete from Employee
where Salary IS NULL;












 