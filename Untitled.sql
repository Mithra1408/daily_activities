create database sql123;
use sql123;
create table employee (EmpID INT PRIMARY KEY,EmpName VARCHAR(50),DeptID INT,Salary INT,ManagerID INT);
INSERT INTO Employee VALUES
(101, 'Arun', 10, 45000, 102),
(102, 'Priya', 20, 52000, 101),
(103, 'Kavin', 10, 38000, 101),
(104, 'Divya', 30, 60000, 102),
(105, 'Ravi', 40, 42000, 101);

select salary from employee order by salary desc limit 2,1;

select max(salary)from employee where salary<(select max(salary)from employee where salary<(select max(salary) from employee));

select EmpName , salary ,
avg(salary) over() as average_salary from employee;

select EmpName,salary ,sum(salary) over(partition by deptID ) as total_salary from employee; 
INSERT INTO Employee VALUES
(106, 'tarun', 10, 45000, 102);
select EmpName,salary,dense_rank() over(order by salary desc) as rank_ from employee;

create table Departments (deptid int , deptname varchar(10));

insert into departments values (10,"it"),(20,"HR"),(30,"sales"),(40,"finance");

create table Employees (empid int ,empname varchar(50),deptid int ,salary int ,managerid int);

insert into Employees values(101 ,"arun",10,50000,null),
(102 ,"priya",10,60000,101),
(103 ,"kavin",10,50000,101),
(104 ,"divya",20,40000,null),
(105 ,"ravi",20,45000,104),
(106 ,"meena",20,55000,104),
(107 ,"vijay",30,35000,null),
(108 ,"ajith",30,45000,107),
(109 ,"surya",30,55000,107),
(110 ,"nila",null,42000,null);

select empname,salary from employees order by salary desc,empid limit 3,3;

select e.empname,m.empname from Employees e left join Employees m on m.empid=e.managerid order by e.empname; 

select empname,salary,deptid,
dense_rank() over (partition by deptid order by salary) as salary_rank from employees;
