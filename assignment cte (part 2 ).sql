# part 2 
create database cte ;
use cte ;
select * from company ;
select * from departments ;
select * from employees ;
select * from items ;



#1 
#Create a CTE that calculates the average item price,
#then display all items whose price is greater than the average
 
with average as(
select item_id , avg(price) as avgg from items group by item_id) 
 select i.item_name , a.avgg from items i join average a 
 on i.item_id = a.item_id  
 where i.price > a.avgg ; 


#2
#Create a CTE that calculates the total number of items per company,
#then display company name and item count.

with total as (select company_id , count(*) as nom from items
 group by company_id)
select c.company_name , t.nom from company c join total t 
on c.company_id = t.company_id ;

#3
#Using a CTE, calculate the average price per company,
#then display companies where the average price is greater than 2000.

with average as (select company_id , avg(price) as avgg from items
group by company_id )
select c.company_name , a.avgg from company c join average a 
on c.company_id = a.company_id 
where a.avgg > 2000 ;


#4
#Create a CTE that joins employees_new and departments_new
#to display employee full name and department name.

# ملحوظة انا مكنتش اعرف ازاي ممكن اعمل 2 سي تي اي في نفس الكويري وراجعت السيشن ملقتهاش 
# والحمدلله اني حضرت الوورك شوب مع حضرتك ولقيت الناس بتعمل 2 سي تي اي في نفس الكويري  
# قللأمانة اضطريت اسال شات جي بي تي يكتبلي القاعدة العامة 
# يعني سألته ازاي عموما يتكتب 2 سي تي ايه لاني كنت بقعد اكتب 
#with كذا مرة طلعت بتتكب اول مرة بس  
# انما حليت السؤال من نفسي انا بس عرفت الكويري بتتكب ازاي 
# وبقول كده عشان الامانة تقتضي التوضيح 
 
with employees_new as (select emp_dept , concat(emp_fname , ' ' , emp_lname) as full_name
 from employees) , 
 departments_new as (select dept_name , dept_code from departments) 
 select employees_new.full_name , departments_new.dept_name
 from employees_new join departments_new
 on employees_new.emp_dept = departments_new.dept_code ;


 
#5
#Using a CTE, find departments where the department budget
#is greater than the average
#budget.

with average_budget as  (select dept_code , avg(dept_budget) as avgg
 from departments group by dept_code)   
select d.dept_name , a.avgg from departments d join average_budget a 
on d.dept_code = a.dept_code
where a.avgg > (select avg(dept_budget) from departments) ;


 
 #6
 #Create a CTE that calculates the number of employees per department,
 #then display departments that have more than one employee.
 
 with numberr as (select emp_dept , count(*) as nomb from employees 
group by emp_dept)
 select d.dept_name , n.nomb from departments d join numberr n 
 on n.emp_dept = d.dept_code
 where nomb > 1 ; 


#7 
#Create a CTE that calculates the average item price across all companies,
#then display companies whose average item price is below the overall average.
select * from items;
with average as ( select company_id ,  avg(price) as avgg
from items group by company_id )
select c.company_name , a.avgg  from company c join average a 
on c.company_id = a.company_id where a.avgg < (select avg(avgg) from average)   ; 
 
 
 
 