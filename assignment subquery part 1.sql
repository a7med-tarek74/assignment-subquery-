#part 1 
create database company22 ; 
use company22 ;
select * from items ;
select * from employees ;
select * from departments ;
select * from company;

#1 
#calculate the average price of each company’s products
# along with the company name.
#Return company_name and average_price.

select c.company_name , t.average_price from company c join 
(select company_id , avg(price) as average_price from items
group by company_id) as t 
 on c.company_id = t.company_id ;

#2 
# find all companies where the average item price is greater
#than the overall average price of all products.

select c.company_name , t.average_price from company c join 
(select company_id , avg(price) as average_price from items 
group by company_id) as t on c.company_id = t.company_id 
 where t.average_price > (select avg(t.average_price) from t);
 
# 3 
# find all items whose price is
#greater than the average price of all items.
#Return item_id, item_name, price, and company_id.

select * from items where
 price > (select avg(price) from items) ; 


#4 
#find all employees who work in
#departments whose department budget is greater than
#the average department budget.
#Return emp_id, emp_fname, emp_lname, and dept_code.

select e.emp_fname , e.emp_lname , emp_id , n.dept_code from employees e join  
(select dept_code from departments where dept_budget >
 (select avg(dept_budget) from departments)) as n
 on e.emp_dept= n.dept_code ;
 
 
 
 ##############5 
#find departments which have more employees than the
#average number of employees per department.
#Return dept_code and dept_name

select d.dept_name , d.dept_code  from departments d join
(select emp_dept , count(*) as numberr from employees 
group by emp_dept) as t
on  d.dept_code = t.emp_dept
where t.numberr > (select distinct(count(emp_dept)) / count(*) from employees );



#6  find all items whose price is less
#than the average price of items for the same company.
#Return item_id, item_name, price, and company_id.


select item_id , item_name, price, m.company_id from items i join 
(select company_id , avg(price) as average_price from items
 group by company_id) as m where i.price < m.average_price  ;
 




#7 
#find departments that have only one employee assigned to
#them.
#Return dept_code, dept_name, and the count of employees.

select d.dept_name , a.emp_dept , a.n  from departments d join 
(select emp_dept , count(*) as n  from employees 
group by emp_dept having count(*) =1) as a 
on d.dept_code = a.emp_dept ;

#8
#find companies whose average
#item price is equal to the minimum average price among all companies.
#Return company_name and average_price

select c.company_name , m.minn  from company c join 
(select company_id , avg(price) as minn  from items 
group by company_id order by minn limit 1) as m  
on c.company_id = m.company_id;

select c.company_name , m.minn  from company c join 
(select company_id , avg(price) as average  from items 
group by company_id)  as m  
on c.company_id = m.company_id where average = (select min(average) from m )  ;




#9
#find employees whose department budget is less than the
#average department budget.
#Return emp_id, emp_fname, emp_lname, and dept_code.


select emp_id , emp_fname , emp_lname from employees e join 
(select dept_name , dept_code  from departments where dept_budget <
(select avg(dept_budget) as average_budget from departments)) as a
on e.emp_dept = a.dept_code ; 

