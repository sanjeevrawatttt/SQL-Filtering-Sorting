Use company_db;

create table Employees(
EmpID int,
EmpName varchar(50),
Department varchar(50),
City varchar(50),
Salary int,
Hiredate date);

Alter table Employees add Hiredate date;

Insert into Employees (EmpID ,EmpName,Department,City,Salary, Hiredate)
Values(
101, "Rahul Mehta", "Sales", "Delhi", 55000, "2020-04-12"),
(102, "Priya Sharma", "HR", "Mumbai", 62000, "2019-09-25"),
(103, "Aman Singh" , "IT", "Bengaluru", 72000, "2021-03-10"),
(104, "Neha Patel", "Sales", "Delhi", 48000,"2022-01-14" ),
(105, "Karan Joshi", "Marketing","Pune",45000, "2018-07-22"),
(106, "Divya Nair", "IT", "Chennai", 81000, "2019-12-11"),
(107, "Raj Kumar", "HR", "Delhi", 60000, "2020-05-28"),
(108, "Simran Kaur", "Finance", "Mumbai", 58000, "2021-08-03"),
(109, "Arjun Reddy", "IT", "Hyderbad", 70000, "2022-02-18"),
(110, "Anjali Das", "Sales", "Kolkata", 51000,"2023-01-15");

-- Q1 : Show employees working in either the ‘IT’ or ‘HR’ departments.
-- Answer 1:
SELECT * from Employees WHERE Department = 'IT' OR Department ='HR'

-- Q2 : Retrieve employees whose department is in ‘Sales’, ‘IT’, or ‘Finance’.
-- Answer 2:
SELECT * from Employees WHERE Department IN ('IT','Sales','Finance')

-- Q3 : Display employees whose salary is between ₹50,000 and ₹70,000.
-- Answer 3:
Select * from Employees where salary BETWEEN '50000' AND '70000';

-- Q4 : List employees whose names start with the letter ‘A’.
-- Answer 4:
select * from Employees where EmpName LIKE "A%";

-- Q5 : Find employees whose names contain the substring ‘an’.
-- Answer 5: 
select * from Employees where EmpName LIKE "%an%";

-- Q6 : Show employees who are from ‘Delhi’ or ‘Mumbai’ and earn more than ₹55,000.
-- Answer 6: 
Select * from Employees where City in ('Dehi', 'Mumbai') AND Salary > 55000;

-- Q7 : Display all employees except those from the ‘HR’ department.
-- Answer 7 :
select * from employees where department not in ('HR')

-- Q8 : Get all employees hired between 2019 and 2022, ordered by HireDate (oldest first).
-- Answer 8:
select * from employees
where year (Hiredate) between '2019' and '2022' 
ORDER BY Hiredate asc;

