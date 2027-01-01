-- Day 1
-- data =collection of raw info
-- database=
-- relational database 
-- DBMS
-- Rdbms- mysql
-- sql
/*
 SQL Commands – List
DDL (Data Definition Language) – CREATE, ALTER, DROP, TRUNCATE
DML (Data Manipulation Language) – INSERT, UPDATE, DELETE
DQL (Data Query Language) – SELECT
DCL (Data Control Language) – GRANT, REVOKE
TCL (Transaction Control Language) – COMMIT, ROLLBACK, SAVEPOINT 
*/
create database sales;
use sales;
CREATE TABLE sales (
    purchase_number INT,
    Date_of_purchase DATE,
    customer_id INT,
    item_code INT
);
CREATE TABLE Customer (
    customer_id INT,
    fist_name VARCHAR(20),
    last_name VARCHAR(20),
    Email_address VARCHAR(30),
    number_of_complaints VARCHAR(20)
);
CREATE TABLE Items (
    item_code INT,
    item VARCHAR(30),
    unit_price INT,
    company_id CHAR(4)
);
CREATE TABLE Companies (
    company_id CHAR(4),
    company_name VARCHAR(30),
    headquarters_phone_number INT
);


-- lecture 2 
-- SQL Constraints — List
-- 1.NOT NULL - Column cannot contain empty (NULL) values. Example: name VARCHAR(50) NOT NULL
-- 2.UNIQUE - All values in the column must be different. Example: email VARCHAR(100) UNIQUE
-- 3.PRIMARY KEY- Uniquely identifies each record. It cannot be NULL.Example: id INT PRIMARY KEY
-- 4.FOREIGN KEY-Links one table with another table. Example: dept_id INT FOREIGN KEY REFERENCES Department(dept_id)
-- 5.CHECK -Ensures that a value satisfies a condition. Example: age INT CHECK(age >= 18)
-- 6.DEFAULT- Gives a default value if no value is provided. Example: city VARCHAR(20) DEFAULT 'Pune'
-- use primary key and foreign key 
create database sales_2;
use sales_2;
CREATE TABLE Companies (
    company_id CHAR(4) PRIMARY KEY,
    company_name VARCHAR(30),
    headquarters_phone_number INT
);
CREATE TABLE Items (
    iteam_code INT PRIMARY KEY,
    item VARCHAR(30),
    unit_price INT,
    company_id CHAR(4),
    FOREIGN KEY (company_id)
        REFERENCES Companies (company_id)
);
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    fist_name VARCHAR(20),
    last_name VARCHAR(20),
    Email_address VARCHAR(30),
    number_of_complaints VARCHAR(30)
);
CREATE TABLE sales (
    purchase_number INT,
    Date_of_purchase DATE,
    customer_id INT,
    item_code INT,
    FOREIGN KEY (customer_id)
        REFERENCES Customer (customer_id),
    FOREIGN KEY (item_code)
        REFERENCES Items (iteam_code)
);


-- lecture no.3 
create database Customers_details;
use Customers_details;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(10),
    country VARCHAR(50)
);
alter table Customers 
modify column phone varchar (20);

SELECT city, COUNT(customer_id) AS total_count
FROM Customers
GROUP BY city
HAVING total_count > 5;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    unit_price DECIMAL(10 , 2 ),
    stock_quantity INT,
    supplier VARCHAR(100)
);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    sale_date DATE,
    total_amount DECIMAL(10 , 2 ),
    sales_status VARCHAR(30),
    payment_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES Customers (customer_id)
);

CREATE TABLE Sales_Items (
    sales_item_id INT PRIMARY KEY,
    sale_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10 , 2 ),
    discount DECIMAL(5 , 2 ),
    total_price DECIMAL(10 , 2 ),
    FOREIGN KEY (sale_id)
        REFERENCES Sales (sale_id),
    FOREIGN KEY (product_id)
        REFERENCES Products (product_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    sale_id INT,
    payment_date DATE,
    amount DECIMAL(10 , 2 ),
    payment_method VARCHAR(20),
    payment_status VARCHAR(20),
    FOREIGN KEY (sale_id)
        REFERENCES Sales (sale_id)
);
select * from Customers;
show tables;

-- lecture 4
-- 1)Sql vs mysql
-- 2) RDBMS
-- 3) char vs varchar
-- 4) constraints 
-- 5) pk and fk

-- ALTER statement
use sales;

-- 1) add primary key

alter table companies 
add primary key (company_id);

alter table customer 
add primary key (customer_id);

alter table items 
add primary key (item_code);

alter table sales 
add primary key (purchase_number);

-- 2) add foreign key
alter table items 
add foreign key(company_id) references companies (company_id);

alter table sales 
add foreign key (customer_id) references customer (customer_id),
add foreign key (item_code) references items (item_code);


-- 3) add column 

alter table customer
add column gender enum("F","M");

alter table customer
add column middel_name varchar(40) after fist_name; 


alter table customer
add column sr_no int first;

-- 4) drop column
alter table customer
drop column sr_no;

alter table customer
drop column middel_name;

alter table customer
drop column gender;

-- 5) rename colunm
alter table customer
rename column number_of_complaints to complaints;

-- 6) modify column 
alter table customer
modify column complaints int;

-- 7) change column
alter table customer
change compla3ints number_of_complaints int;


-- insert into 
insert into customer (customer_id,fist_name ,last_name ,Email_address,number_of_complaints)
values (101,"pragati","bhor","pragati@gmail.com",5);

select * from customer;

alter  table customer
add unique key (Email_address);






-- lecture 5  
use employees;
show tables;

-- Select 

select * from departments;
select * from dept_manager;
select * from employees;
select * from salaries;
select * from titles;
select * from dept_emp;

-- extract all the recordes from the employees tables who's first_name is saniya .

-- 1) find the condition = first_name is saniya 
-- 2) find the condition  column= fist_name
-- 3) yes

SELECT *FROM employees
WHERE first_name = 'saniya';

-- extract all the female employees records from employees table 
select emp_no,first_name,last_name,gender from employees 
where gender="F";

-- extract all the male employees records from employees table fist_name is shiv;
select * from employees 
where gender="M" and first_name="shiv";

-- extract all the  employees records from employees table who's first name  is shiv,saniya,parto

select * from employees
where first_name="shiv" or first_name="saniya" or first_name="parto";

-- extract all the  employees records from employees table is shiv,saniya,parto,chirstian,georgi

select * from employees
where first_name in ("shiv","saniya","parto","chirstian","georgi");

-- extract all the  employees records from employees table where first_name not is shiv,saniya,parto,chirstian,georgi
select * from employees
where first_name not in ("shiv","saniya","parto","chirstian","georgi");

-- extract all the  employees records from employees table who's fist_name start with A
select * from employees
where first_name like ("A%");

-- extract all the  employees records from employees table who's fist_name end  with A
select * from employees
where first_name like ("%A");

-- any position = A
select * from employees
where first_name like ("%A%");

-- second last =B
select * from employees
where first_name like ("%B_");

-- total char= 5 and 2 nd position with A 
select * from employees
where first_name like ("_A___");

-- total char= 5 and 2 nd position with A  and gender ="M"
select * from employees
where first_name like ("_A___") and gender="M";

select * from employees
where first_name  like ("A%");

select * from employees
where first_name not like ("%A%");



-- lecture 7

-- total number of char =5 and second last =t 
select * from employees
where first_name like("___t_")


-- <,>,<=,>=,=,<>,!

use employees;
-- extract  all the employees salary records who's salary is higherthen 80000

select * from salaries
where salary > 80000;


select * from salaries
where salary <= 50000;

-- 80000 and 1200000
select * from salaries
where salary > 80000 and salary <1200000;


select * from salaries
where emp_no < 10011;

-- where (and ,or,in,not in,like,not like ,>,<,<=,>=,)

select * from salaries
where salary = 80000;

select * from salaries
where salary <> 80000;

select * from salaries
where salary != 80000;

select * from salaries
where salary not in ( 80000);

-- Aggregate Function 
-- 1) sum
-- 2) min
-- 3) max
-- 4) avg 
-- 5) count 
-- function have two type 1) predefind 2) user definde
-- to perform calculation 


-- find the total_salary paid to emp 10001

select emp_no ,sum(salary) as total_salary
from salaries
where emp_no= 10001;

-- find the each employees total salary 
select emp_no ,sum(salary) as total_salary
from salaries
group by emp_no;

-- find how many male and female emp working in the company 
select gender,count(emp_no) as No_of_emp
from employees
group by gender;

-- find how many  emp working in the each department 
select dept_no,count(emp_no) as No_of_emp 
from dept_emp
group by dept_no;

-- find the total salary for each  employes
-- who's emp_no is higher then 11000 and who's total_salary is higher then 1200000


select emp_no ,sum(salary) as total_salary
from salaries
where emp_no >11000
group by emp_no
having  total_salary >1200000;

-- where and having --- imp 


-- find how many  emp working in the each department 
-- show only those departments who have more then 50000 empworking  

select dept_no,count(emp_no) as No_of_emp 
from dept_emp
group by dept_no
having No_of_emp >50000;

-- find all emp total_salary  where  emp_no grather then 11000 and total_salary grether then 1200000 

select emp_no ,sum(salary)as total_salary
from  salaries
where emp_no> 11000
group by emp_no 
having total_salary >120000
order by  total_salary desc
limit 5; 






-- lecture 8 
-- joins

-- find total salary for each employees
select emp_no, first_name,last_name, sum(salary) as total_salary
from salaries
group by emp_no;

-- joins 
-- 1)inner join
-- 2) outer joins - A) left outer join /left join 
--                  B) right outer join/right join
-- 3) cross join
-- 4) self join 
-- 5)full outer join 


-- relation between table'
-- row level operation 

select employees.emp_no,employees.first_name,employees.last_name,salaries.salary
from employees join salaries on employees.emp_no= salaries.emp_no;

select employees.emp_no,employees.first_name,employees.last_name,salaries.salary
from employees left join salaries on employees.emp_no= salaries.emp_no;

select employees.emp_no,employees.first_name,employees.last_name,salaries.salary
from employees right  join salaries on employees.emp_no= salaries.emp_no;

select employees.emp_no,employees.first_name,employees.last_name,salaries.salary
from employees left  join salaries on employees.emp_no= salaries.emp_no
where salary is null;



-- lecture 9 date 18/09/2026
-- find how many emp working in each department 


use employees;
select dept_emp.dept_no,departments.dept_name ,count(dept_emp.emp_no)as no_of_emp
from dept_emp join departments on dept_emp.dept_no= departments.dept_no
group by departments.dept_name
having no_of_emp>50000;

-- find all manager first_name ,last_name,gender 

select e.first_name,e.last_name,e.gender,(d.emp_no) as total_emp
from dept_manager d inner join employees e on d.emp_no = e.emp_no
group by total_emp;


-- find many emp 

select t.title,count(t.emp_no) as total_emp
from titles t join employees e on t.emp_no= e.emp_no 
group by t.title;

select title ,count(emp_no ) as total_emp
from titles
group by title;

select title ,count(emp_no ) as total_emp
from titles
where title like ('s%')
group by title;



select d.emp_no,e.first_name ,e.last_name ,sum(s.salary) as total_salary 
from dept_manager d join salaries s on d.emp_no = s.emp_no 
join employees e on e.emp_no = d.emp_no
group by d.emp_no;


select  dept_name , sum(salary) as total_salary 
from departments d join dept_emp de on d.dept_no = de.dept_no 
join salaries s on s.emp_no = de.emp_no 
group by d.dept_name;

-- Display the first name, last name, and department number of all employees.
select e.first_name ,e.last_name ,d.dept_no 
from employees e join dept_emp d on  d.emp_no=e.emp_no;


-- Display all employees along with their department number.Even if an employee does not belong to any department, that employee should still appear.

select e.emp_no,e.first_name,d.dept_no
from employees e left join dept_emp d on e.emp_no= d.emp_no;

-- Display all departments along with the employee numbers working in each department.Even if a department has no employees, that department should still appear.

select d.dept_name ,de.emp_no
from dept_emp de right join departments d   on  d.dept_no= de.dept_no;


-- Question 4 — Multiple JOIN 🔵 Display: Employee first name Employee last name Department name
 select e.first_name ,e.last_name,d.dept_name
 from employees e join dept_emp de on e.emp_no=de.emp_no 
 join departments d on de.dept_no = d.dept_no;

-- Display the first name, last name, department name, and salary of employees whose salary is greater than 80,000.
 select e.first_name ,e.last_name,d.dept_name ,s.salary
 from employees e join dept_emp de on e.emp_no=de.emp_no 
 join departments d on de.dept_no = d.dept_no
 join salaries s on  s.emp_no = e.emp_no
 where s.salary >80000;
 
 -- Find the total number of employees working in each department.
 select d.dept_name ,count(e.emp_no) as total_emp
 from dept_emp de join employees e on de.emp_no = e.emp_no
 right join departments d on de.dept_no= d.dept_no
 group by d.dept_name;
 
 
 
 
 -- ********************** self join ************************
 use employees;
 CREATE TABLE info (
    emp_id INT,
    emp_name VARCHAR(40),
    manager_id INT
);
 insert into info values(1,"shiv",5),(2,"om",4),(3,"sakshi",2),(4,"rahul",1),(5,"sham",3);
 
 
select * from info;

select a.emp_id,a.emp_name ,b.emp_name as manager_name ,A.manager_id
from info a join info b on 
a.manager_id = b.emp_id;
 

-- Question 7  Find departments having more than 50,000 employees
select dept_no ,count(emp_no)as total_NO_OF_emp
from dept_emp 
group by dept_no
having total_NO_OF_emp> 50000;

-- Find departments having more than 50,000 employees and display: Department name Total employees
select d.dept_name ,count(de.emp_no)as total_NO_OF_emp
from dept_emp de  join departments d on de.dept_no = d.dept_no 
group by dept_name
having total_NO_OF_emp> 50000;

-- Find departments where the average salary is greater than 60,000.
 select d.dept_name ,avg(s.salary) as total_salary
 from dept_emp de join  salaries s on de.emp_no = s.emp_no
 join departments d on d.dept_no = de.dept_no
 group by dept_name
 having total_salary>60000;
 
 -- Find the department with the highest average salary.
  select d.dept_name ,avg(s.salary) as highest_average_salary
 from dept_emp de join  salaries s on de.emp_no = s.emp_no
 join departments d on d.dept_no = de.dept_no
 group by dept_name
 order by highest_average_salary desc
 limit 1;
 
 -- Find the top 3 departments based on average salary.
 select d.dept_name ,avg(s.salary) as highest_average_salary
 from dept_emp de join  salaries s on de.emp_no = s.emp_no
 join departments d on d.dept_no = de.dept_no
 group by dept_name
 order by highest_average_salary desc
 limit 3;

-- Find employees who have worked in more than one department.

select e.emp_no,e.first_name,e.last_name, count( DISTINCT de.dept_no) as no_of_dept
from employees e join dept_emp de on e.emp_no= de.emp_no 
group by e.emp_no
having no_of_dept >1;

-- Find employees who have worked in the Sales department.

select e.emp_no,e.first_name,e.last_name ,d.dept_name
from employees e join dept_emp de on e.emp_no= de.emp_no 
join departments d on d.dept_no = de.dept_no
where d.dept_name ="Sales";


-- lecture 10 ----------------------
-- Display each customer's customer_id, first_name, last_name, and the number of sales/orders they have made.

use customers_details;
select c.customer_id, c.first_name, c.last_name,count(s.sale_id) as total_sales
from customers c left join sales s on c.customer_id = s.customer_id
group by c.customer_id
having total_sales is not null
order by c.customer_id asc;

-- 2) Display each customer's name and their total sales amount.
select  c.first_name,c.last_name,sum(s.total_amount) as total_sales
from customers c left join sales s on c.customer_id = s.customer_id
group by c.customer_id;

-- 3) Display each product category and the number of products available in each category.

select category,count(product_id) as No_of_product 
from products
group by category;

-- 4) Find the average unit price of products in each category.
select p.category,avg(p.unit_price) as avg_unit_price 
from products p 
group by p.category;

-- 5) Display each customer and their average order value.

select c.customer_id, c.first_name, c.last_name,avg(s.total_amount) as avg_total_amount
from customers c left join sales s on c.customer_id = s.customer_id
group by c.customer_id;


SELECT c.customer_id,
       c.first_name,
       c.last_name
FROM customers c
LEFT JOIN sales s
    ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;


-- lecture 11
-- find the emp salary record who's salary is highert then avg salary of all emp 

use employees;
select avg(salary) avg_salary 
from salaries;

select * from salaries 
where salary > 63761.2043;


select * from salaries 
where salary >(select avg(salary) avg_salary 
from salaries);             -- scalar sub query

-- find the manager emp_no,fist_name,last_name,gender 
-- norml way 
select dm.emp_no,e.first_name,e.last_name,e.gender
from employees e right join dept_manager dm on e.emp_no = dm.emp_no;

-- ***** (in )sub query way ******

select emp_no,first_name,last_name,gender
from employees
where emp_no in (select emp_no from dept_manager);


-- ***** (exists )sub query way ******
select emp_no,first_name,last_name,gender
from employees e
where exists (select * from dept_manager dm where e.emp_no = dm.emp_no);

-- find the all manager  emp_no,first_name,last_name,gender there titel should be manager in titlet TABLE 
select emp_no,first_name,last_name,gender
from employees
where emp_no in(select emp_no from dept_manager  Where  emp_no in (select emp_no from titles where title="manager" ));

-- -- Display each customer's customer_id, first_name, last_name, and the number of sales/orders they have made.

use customers_details;

SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    (SELECT  COUNT(s.sale_id)
        FROM sales s
        WHERE c.customer_id = s.customer_id)
        AS no_of_sales
FROM customers c;

-- 2) Display each customer's name and their total sales amount.
select * ,
(select sum(total_amount) from sales s where  s.customer_id = c.customer_id) as total_salas
from  customers c;

-- 5) Display each customer and their average order value.
select * ,
(select avg(s.total_amount) from sales s where  s.customer_id = c.customer_id) as avg_order_values
from  customers c;



-- **************** lectures no 11  vimp ****************************

-- commit,rollback,savepoint,delete,update,drop,tuncate 
use employees;
commit;
select * from employees;

update employees
set first_name="pragati"
where emp_no =10001;

select * from employees;

update employees
set first_name="krushna"
where emp_no =10002;

rollback;
commit;
select * from employees;


-- creat a dami table 

create table emp_100 as 
select * from employees
limit 100;

select * from emp_100;

commit;

delete  from emp_100
where emp_no = 10001;

set SQL_SAFE_UPDATES =0;

select * from emp_100;

delete  from emp_100
where emp_no = 10002;

select * from emp_100;

delete  from emp_100;
select * from emp_100;

 rollback;
 commit;

select * from emp_100;


-- truncate DOES APPLYA commit AND rollback 

truncate TABLE EMP_100;
select * from emp_100;


DROP TABLE EMP_100;

-- create a DEMO Table structure only not a  data 
create table emp_1001 as 
select * from employees
where 1=2; -- give the fals condition 

drop table emp_1001;

-- create a DEMO Table with data 
create table emp_100 as 
select * from employees;

select * from emp_100;

commit;

-- savepoint 

delete  from emp_100
where emp_no = 10002;

savepoint abc;

delete  from emp_100
where emp_no = 10001;

savepoint bcs;

delete  from emp_100;

select * from emp_100;

rollback to bcs;
commit;

select * from emp_100;





--  ********************* lectures no 12 vimp ******************************

-- case statements 
-- windows function 
select emp_no,first_name,last_name,
case 
 when gender ="M" then "Male"
 else "female "
  end  as gender
  from employees;


 select e. emp_no ,e. first_name , e.last_name, sum(s.salary) as total_salary ,
 case 
    when sum(s.salary)>1200000 then " Higher salary rang "
	when sum(s.salary)>800000 then  "medium_salary rang "
	when sum(s.salary)>500000 then "low salary rang "
     else " very low salary rang"
 end as total_salary_rang
 from employees e join salaries s on e.emp_no=s.emp_no
group by e.emp_no;



-- windows function 
-- 1) row_number()
-- 2) rank()
-- 3)dense_rank()
-- 4) lag
-- 5) lead()

use employees;
-- 1) row_number 

select emp_no ,salary from salaries;

select emp_no ,salary , row_number() over ()  as row_num 
from salaries;

select emp_no ,salary , row_number() over (partition by emp_no )  as row_num 
from salaries;


select emp_no ,salary , row_number() over (partition by emp_no  order by salary )  as row_num 
from salaries;


-- ********** highet salary of each emp  using window function  **************
select * 
from (select emp_no ,salary , row_number() over (partition by emp_no  order by salary desc )  as row_num 
from salaries) as A
where row_num = 1;

select A.emp_no ,A.salary
from (select emp_no ,salary , row_number() over (partition by emp_no  order by salary )  as row_num 
from salaries) as A
where A.row_num = 1;

-- ********** highet salary of each emp  using aggarition function  **************

select emp_no,max(salary) as high_salary 
from salaries 
group by emp_no;

-- ********** FIND THE  highet salary  ************
select max(salary) as high_salary 
from salaries ;

-- ********** FIND THE  highet salary using limit and offset ************

select * from salaries 
order by salary desc
limit 1;

-- ********** FIND THE  highet salary using windown function ************
select A.emp_no ,A.salary
from (select emp_no ,salary , row_number() over (  order by salary desc )  as row_num 
from salaries) as A
where A.row_num = 1;

-- ********** FIND THE second  highet salary using limit and offset ************
select * from salaries 
order by salary desc
limit 1 offset 1;

-- ********** FIND THE second  highet salary using sunquery  ************
select max(salary) as high_salary 
from salaries
where salary<(select max(salary) as high_salary 
from salaries);
-- ********** FIND THE  second highet salary  using windown function ************
select A.emp_no ,A.salary
from (select emp_no ,salary , row_number() over (  order by salary  desc)  as row_num 
from salaries) as A
where A.row_num = 2;


-- ********** FIND THE  3rd  highet salary  for each emp using windown function ************
select A.emp_no ,A.salary
from (select emp_no ,salary , row_number() over (partition by emp_no  order by salary desc )  as row_num 
from salaries) as A
where A.row_num = 3;


-- ********** FIND THE  4th  highet salary  for salaries table using windown function ************
select A.emp_no ,A.salary
from (select emp_no ,salary , row_number() over (order by salary desc)  as row_num 
from salaries) as A
where A.row_num = 4;

-- ********** FIND THE 4th  highet salary   from salaries table using limit and offset ************
select emp_no,salary from salaries 
order by salary desc
limit 1 offset 3;

-- ********** FIND THE 4th  highet salary using sunquery  ************
select max(salary) as high_salary 
from salaries
where salary<(select max(salary) as high_salary 
from salaries where salary<(select max(salary) as high_salary 
from salaries where salary<(select max(salary) as high_salary 
from salaries )) );


use employees;

-- ********** lecture no 13 ********************* 

-- 2) rank() , dense_rank()

select A.emp_no, A.salary ,a.r_no from ( select emp_no , salary , rank() over(partition by emp_no  order by salary desc)
as r_no  from salaries) as A
where emp_no =11839;

select A.emp_no, A.salary ,a.r_no from ( select emp_no , salary , rank() over(partition by emp_no  order by salary desc)
as r_no  from salaries) as A
where r_no=3 and emp_no =11839;

-- find the nth highest salary using dense_rank 
select A.emp_no, A.salary ,a.r_no from ( select emp_no , salary ,dense_rank() over(partition by emp_no  order by salary desc)
as r_no  from salaries) as A
where r_no=3 ;

select A.emp_no, A.salary ,a.r_no from ( select emp_no , salary ,dense_rank() over(order by salary desc)
as r_no  from salaries) as A
where r_no=3 ;

-- find the nth highest salary from salaries table 
select A.emp_no, A.salary ,a.r_no from ( select emp_no , salary ,dense_rank() over(order by salary desc)
as r_no  from salaries) as A
where r_no= 5 ;

-- find the nth highest salary from salaries table  using limit and offsrt
select emp_no,salary 
from salaries 
order by salary desc
limit 1 offset 5;


-- -- 4) lag()
-- 5) lead()


-- find the each and very salary for eche emp
select emp_no,salary ,lag(salary ) over (partition by emp_no) as previous_salary 
from salaries;

select emp_no,salary ,lag(salary ) over (partition by emp_no) as previous_salary ,
salary - lag(salary ) over (partition by emp_no) as salary_increased_by
from salaries;


select emp_no,salary ,lead(salary ) over (partition by emp_no) as next_salary 
from salaries;

select emp_no,salary ,lead(salary ) over (partition by emp_no) as next_salary ,
lead(salary ) over (partition by emp_no)  - salary   as salary_increased_by
from salaries;


-- >2000 then high increments 
-- >1500 medium increments 
-- > 1000 then incremeny=ts 
-- < very low increment 

select emp_no,salary ,lead(salary ) over (partition by emp_no) as next_salary ,
lead(salary ) over (partition by emp_no )  - salary   as salary_increased_by,
case  
 when lead(salary ) over (partition by emp_no)  - salary  >2000 then "high increments "
 when  lead(salary ) over (partition by emp_no)  - salary  >1500 then "medium increments "
when  lead(salary ) over (partition by emp_no)  - salary  >1000 then "low increments "
else "very low increment"
end as salary_increment_rang
from salaries;


-- Find the top 3 highest salaries for each employee using a window function.
select a.emp_no,a.salary ,a.r_no from
(select emp_no,salary , dense_rank() over(partition by emp_no order by salary desc) as r_no from salaries ) as a
where a.r_no= 3;

-- For each department, find the employees with their salary ranked from highest to lowest

select de.emp_no ,de.dept_no , s.salary , dense_rank() over (partition by dept_no order by salary desc ) 
as highet_to_lowest  from salaries s join  dept_emp de on s.emp_no = de.emp_no  ;
 
-- Using the salaries table:  Find each employee's salary and their previous salary, along with the salary difference
 
 select emp_no ,salary ,lag(salary) over (partition by emp_no   ) as previous_salary ,
 salary - lag(salary) over (partition by emp_no  ) as salary_difference
 from salaries;
 
 
-- Using the salaries table: Find each employee's current salary and their next salary, and calculate the expected salary increase.
select emp_no ,salary ,lead(salary) over (partition by emp_no  order by from_date  ) as next_salary ,
lead(salary) over (partition by emp_no order by from_date  )- salary  as expected_salary_increase
 from salaries;

-- Using the salaries table: Find each employee's highest salary and show it alongside every salary record of that employee.

-- use a FIRST_VALUE ()

select emp_no , salary ,FIRST_VALUE(salary) OVER (
    PARTITION BY emp_no
    ORDER BY salary DESC
) as highest_salary  from salaries ;

-- Using the salaries table, find the lowest salary of each employee and display it beside every salary record

-- FIRST_VALUE + ASC  → Lowest salary
--  FIRST_VALUE + DESC → Highest salary\

select emp_no , salary ,FIRST_VALUE(salary) OVER (
    PARTITION BY emp_no
    ORDER BY salary asc
) as highest_salary  from salaries ;

-- Using the salaries table: Find the total salary earned by each employee over all their salary records.

select a.emp_no,a.salary ,a.total_salary from
(select emp_no,salary , sum(salary) over( partition by emp_no) as total_salary from salaries ) as a ;


-- Using the salaries table: Find the average salary of each employee and display it alongside every salary record
  select a.emp_no,a.salary ,a.avg_salary from
(select emp_no,salary , avg(salary) over( partition by emp_no) as avg_salary from salaries ) as a ;

-- Using the salaries table: For each employee, calculate the running total of their salary records in date order

select emp_no ,salary , sum(salary) over (partition by emp_no order by from_date ) as running_total
from salaries;

-- sing the salaries table: Find the running average salary for each employee based on from_date.
select emp_no ,salary , avg(salary) over (partition by emp_no order by from_date ) as avg_running_total
from salaries;

-- Using employees and salaries: Find the salary rank of each employee based on salary, from highest to lowest.

select e.emp_no, s.salary, e.first_name ,rank()  over(order by salary desc) as rank_no  from salaries s join employees e on s.emp_no = e.emp_no;

-- Department-wise Ranking 
-- Using employees, dept_emp, and salaries: Find the salary rank of employees separately within each department.

  
select  de.dept_no, e.emp_no, s.salary  ,rank()  over(partition by de.dept_no order by salary desc) as dept_salary_rank  from salaries s join employees e on s.emp_no = e.emp_no join dept_emp  de on de.emp_no = e.emp_no;

-- Using the employees table: Find how many employees belong to each gender, and show the count beside every employee.

select emp_no , first_name , gender,count(*) 
over (partition by gender) as gender_count from employees;

-- Using the salaries table: Find the highest salary of each employee and show it beside every salary record.
select emp_no , salary ,max(salary) over (partition by emp_no )
 as highest_salary 
from salaries;

-- Using the salaries table: Find the lowest salary of each employee and show it beside every salary record
select emp_no , salary ,min(salary) over (partition by emp_no )
as lowest_salary 
from salaries;

-- Using the salaries table:Give a unique number to each salary record of every employee, starting from 1, based on from_date.
select emp_no , salary ,row_number() over (partition by emp_no order by from_date)
as row_no
from salaries;

-- 🔥 Next Question — ROW_NUMBER() + filtering Find the latest salary record of every employee.
SELECT 
    emp_no,
    salary,
    from_date
FROM (
    SELECT 
        emp_no,
        salary,
        from_date,
        ROW_NUMBER() OVER (
            PARTITION BY emp_no
            ORDER BY from_date DESC
        ) AS row_no
    FROM salaries
) AS a
WHERE row_no = 1;

-- ***************** lecture no 14 ******************************** 
-- CTE 
use employees;

-- find how many female emp salary records ,
-- who's salary is higher than avg salary all male  employess 
--  female emp salary records
  select s.* from salaries s join employees e on s.emp_no = e.emp_no 
  where e.gender="F";
-- avg salary all male  employess 
select avg(salary) as avg_salary from salaries s join employees e on e.emp_no = s.emp_no 
where e.gender = "m";

with f_salary_record as (select s.* from salaries s join employees e on s.emp_no = e.emp_no 
  where e.gender="F"),
m_avg_salary_r as (select avg(salary) as avg_salary from salaries s join employees e on e.emp_no = s.emp_no 
where e.gender = "m")
select count(*) as no_of_famela_emp from f_salary_record f join m_avg_salary_r m
where f.salary > m.avg_salary ;


-- find the 3 rd highet salary for each emp 
 with emp_rank as (select emp_no ,salary ,dense_rank() over (partition  by emp_no order by salary desc ) as r_no from salaries)
 select * from emp_rank e
 where e.r_no =3;
 
 -- find the how many male employess salary records 
 -- who"s saalary is higher than avg salary of all female emp 
 -- who's manager in respective departmne 
 
 -- male employess salary records
 
 select s.* from salaries s join employees e on e.emp_no = s.emp_no 
 where e.gender ="m";
 
-- avg salary of all female emp 
 -- who's manager in respective departmne 
 select avg (salary) as f_avg_salary from salaries s join employees e on e.emp_no= s.emp_no join dept_manager dm on dm.emp_no = e.emp_no 
 where e.gender ="f";
 
 
 with m_salary_records as (select s.* from salaries s join employees e on e.emp_no = s.emp_no 
 where e.gender ="m"),
 avg_salary_female_r as ( select avg (salary) as f_avg_salary from salaries s join employees e on e.emp_no= s.emp_no join dept_manager dm on dm.emp_no = e.emp_no 
 where e.gender ="f")
 select count(*) as no_of_male_emp ,(select count(*)from m_salary_records) from  avg_salary_female_r  a join m_salary_records m 
 where m.salary > a.f_avg_salary;
 
 
 -- find the how many female emp salary records who's salary is higher then avg_salary of all employees 
 -- who's working in faninace departemnt 
 
with f_salary_record as (select s.* from salaries s join employees e on s.emp_no = e.emp_no 
where e.gender = "f"),
avg_salary_all_emp as (select avg(salary) as all_emp_avg_salary from salaries s join dept_emp e on s.emp_no= e.emp_no join departments d on d.dept_no = e.dept_no 
where dept_name = "finance")
select count(*) as no_of_female_emp from avg_salary_all_emp a join f_salary_record f
where f.salary > a.all_emp_avg_salary;
 
 
 
 
 
 


select s.* from salaries  s join employees e on e.emp_no = s.emp_no
where e.gender ="M";

SELECT AVG(s.salary) AS avg_salary
FROM dept_manager dm
JOIN employees e 
    ON dm.emp_no = e.emp_no
JOIN salaries s 
    ON e.emp_no = s.emp_no
WHERE e.gender = 'F';

with m_emp_record as (select s.* from salaries  s join employees e on e.emp_no = s.emp_no
where e.gender ="M"),
f_m_avg_salary as (SELECT AVG(s.salary) AS avg_salary
FROM dept_manager dm
JOIN employees e 
    ON dm.emp_no = e.emp_no
JOIN salaries s 
    ON e.emp_no = s.emp_no
WHERE e.gender = 'F')
select count(*) as no_of_records from m_emp_record m join f_m_avg_salary f 
where m.salary > f.avg_salary;

-- Find the employees whose salary is greater than 80,000 using a CTE.
 
 with emp_salary as (select * from salaries )
 select * from emp_salary e
 where e.salary > 80000;

-- Find the average salary of each employee using a CTe 
with emp_avg_salary as (select emp_no ,avg(salary) as avg_salary  from salaries group by emp_no )
select * from emp_avg_salary;

-- Find employees whose average salary is greater than 70,000 using a CTE.
with emp_avg_salary as (select emp_no ,avg(salary) as avg_salary  from salaries group by emp_no )
select * from emp_avg_salary e
where e.avg_salary > 70000;

-- Find the department with the highest average salary using a CTE.

with department as (select d.dept_no,d.dept_name, avg(s.salary) h_avg_salary from salaries s join dept_emp de on s.emp_no=de.emp_no join departments d 
on d.dept_no=de.dept_no 
group by d.dept_no)
select dept_no,dept_name from department 
order by h_avg_salary desc
limit 1;

-- Find the top 3 departments based on their total salary using a CTE.
select d.dept_no, d.dept_name , sum(s.salary) as total_salary from salaries  s join dept_emp de on de.emp_no = s.emp_no join departments d on d.dept_no = de.dept_no 
group by d.dept_no
order by total_salary desc
limit 3;

-- Find employees whose salary is greater than the average salary of all employees









-- *********************** lecture 15 ************************
use employees;

select * from employees;
select * from employees 
having first_name = "Parto";


select emp_no from employees
union
select emp_no from dept_manager;

SELECT COUNT(*) FROM employees;
select count(gender) from employees;



-- Find the highest salary in each department.
select d.dept_no,max(s.salary) as highet_salary from salaries s join dept_emp dm on s.emp_no=dm.emp_no join departments d on d.dept_no=dm.dept_no
group by d.dept_no 
order by highet_salary DESC ;

-- Question 11: Find Employees Earning More Than the Average Salary
select* from salaries 
where salary >(select avg(SALARY) from salaries);

-- Question 12: Find Employees Who Earn the Highest Salary

select * from salaries where salary= (select max(salary) as highet_salary from salaries);

-- Write a query to display each salary that appears more than once in your salaries table, along with its count.
select salary ,count(*) from salaries 
group by salary
having count(*)>1;


-- Question 14: Find Employees Earning More Than Their Department's Average Salary
select s.emp_no,s.salary,de.dept_no from salaries s join dept_emp de on s.emp_no= de.emp_no 
where salary>(select avg(s1.salary)as avg_salary from salaries s1 join dept_emp de2 on s1.emp_no= de2.emp_no where de.emp_no=de2.emp_no);

use employees;
select emp_no ,first_name,last_name ,gender from employees 
where emp_no in (select emp_no from dept_manager);

-- all female employee records salary
-- whose salary is higher than avg salary of all male records
select s.emp_no, s.salary from employees e join salaries s on e.emp_no=s.emp_no where gender="F";

with female_salary_records as (select s.* from employees e join salaries s on e.emp_no=s.emp_no where gender="F"),
male_avg_salary as (select avg(salary) as avg_salary from employees e join salaries s on e.emp_no=s.emp_no where gender="M")
select count(*) as records from female_salary_records f join male_avg_salary m where f.salary > m.avg_salary;



-- Display employee names along with their department names.
select e.first_name, d.dept_name from employees e  join dept_emp de on e.emp_no=de.emp_no
join departments d on d.dept_no=de.dept_no;


select dept_name from departments;

-- Find the number of employees in each department.
select count(e.emp_no) as employee_count, d.dept_no from employees e join dept_emp d on e.emp_no=d.emp_no
group by d.dept_no;

-- Find all department managers with their department names.
select dm.dept_no, d.dept_name from dept_manager dm join dept_emp de on de.dept_no=dm.dept_no
 join departments d on dm.dept_no=d.dept_no;
 
 -- Employees earning more than average salary
 select emp_no,salary from salaries where salary > (select avg(salary) as avg_salary from salaries);

select avg(salary) as avg_salary from salaries;

-- Find the second-highest distinct salary from the salaries table.
select max(salary) as max_salary from salaries where salary <(select max(salary) as max_salary from salaries);

-- Employees earning more than employee 10001
-- Find employees whose current salary is greater than the current salary of employee number 10001.
select emp_no  from salaries where salary > ( select max(salary) from salaries where emp_no=10001);

-- Employees earning more than their department's average salary
select s.emp_no from salaries s  join dept_emp de on s.emp_no=de.emp_no 
where s.salary > (select avg(salary) from salaries s1  join dept_emp de2 on s1.emp_no=de2.emp_no where de.emp_no=de2.emp_no );

-- Assign a row number to employees based on their salary in descending order.
select emp_no,salary, row_number() over(order by salary desc) as row_num from  salaries;

-- Rank employees according to their salary.
select emp_no,salary, dense_rank() over(order by salary desc) as rank_num from salaries;


-- Find the top 3 highest-paid employees.
select A.emp_no, A.salary, A.rank_num
from
(select emp_no,salary, dense_rank() over(order by salary desc) as rank_num from salaries) as A
where A.rank_num <=3;

-- Find the second-highest-paid employee in each department.
select A.emp_no, A.salary, A.rank_num
from
(select s.emp_no,s.salary, dense_rank() over(partition by dept_no order by salary desc) as rank_num from salaries s join dept_emp de on s.emp_no = de.emp_no) as A
where A.rank_num =2;

-- Find the top 3 highest-paid employees in each department.
select A.emp_no, A.salary, A.rank_num
from
(select s.emp_no,s.salary, dense_rank() over(partition by dept_no order by salary desc) as rank_num from salaries s join dept_emp de on s.emp_no = de.emp_no) as A
where A.rank_num <=3;

-- Display the previous employee's salary using LAG().
select emp_no,salary, lag(salary) over(partition by emp_no) as previous_salary from salaries;

-- Display the next employee's salary using LEAD().
select emp_no,salary, lead(salary) over(partition by emp_no) as next_salary from salaries;

-- Find the difference between an employee's salary and the previous employee's salary.
select emp_no,salary, lag(salary) over(partition by emp_no) as previous_salary, salary- lag(salary) over(partition by emp_no) as previous_salary from salaries;

-- Calculate department-wise salary rankings using DENSE_RANK().
select de.dept_no, s.salary, dense_rank() over(partition by de.dept_no order by salary desc) as ranking from salaries s join dept_emp de on s.emp_no = de.emp_no;

-- Create a CTE to display employees earning more than 60,000.
with emp_salary as (select * from salaries where salary > 60000) select * from emp_salary;

-- Create a CTE to find the highest salary in each department.
with highest_salary as (select max(salary) from salaries s join dept_emp de on s.dept_no=de.dept_no  group by dept_no) select * from highest_salary;

select * from employees;






