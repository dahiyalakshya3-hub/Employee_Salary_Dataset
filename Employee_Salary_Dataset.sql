create table employee_salary_dataset(
id int,
experience_years int ,
age int,
gender varchar(10),
salary int


);

select * from employee_salary_dataset;

select id, gender, salary 
from employee_salary_dataset;

select id, salary
from employee_salary_dataset
where salary > 100000;

select gender ,salary
from employee_salary_dataset
where gender='Female'
and salary > 100000;

select gender,sum(salary) as total_salary
from employee_salary_dataset
where gender = 'Male'
group by gender;

select sum(salary) as total_salary
from employee_salary_dataset
where gender='Male';

select experience_years, avg(salary) as avg_salary
from employee_salary_dataset
group by experience_years;

select experience_years, round(avg(salary)) as avg_salary
from employee_salary_dataset
group by experience_years;

select * from employee_salary_dataset
where salary> (select avg(salary) 
from employee_salary_dataset);

select max(salary) as second_highest_salary
from employee_salary_dataset 
where salary < (
select max(salary) from employee_salary_dataset);

select distinct max(salary) as second_highest_salary
from employee_salary_dataset
where salary < (
select max(salary) from employee_salary_dataset
)
limit 1;

select max(salary) from
employee_salary_dataset 
where salary < (select max(salary) from
employee_salary_dataset 
where salary < (select max(salary) from
employee_salary_dataset));

with salary_rank as (
select salary,
dense_rank() over (order by salary desc) as rnk
from employee_salary_dataset
)
select salary from salary_rank
where rnk = 3;

with salary_rank as (
select salary, 
dense_rank() over (order by salary desc) as rnk
from employee_salary_dataset
)
select salary from salary_rank
where rnk = 10;

with salary_rank as (
select salary,
dense_rank() over (order by salary desc) as rnk
from employee_salary_dataset
)
select salary from salary_rank
where rnk = 15;

select id, salary, avg(salary) over() as overall_average_salary,
salary - avg(salary) over() as salary_difference 
from employee_salary_dataset;

select id, salary,max(salary) over() as overall_max_salary,
salary - max(salary) over() as salary_difference
from employee_salary_dataset;

select *, row_number() over(order by salary desc) as rn
from employee_salary_dataset;

select *,row_number() over(order by salary asc) as rnk
from employee_salary_dataset;

select *, rank() over(order by salary desc) as rnk
from employee_salary_dataset;

select *, dense_rank() over(order by salary desc) as rnk
from employee_salary_dataset;

select *, dense_rank() over(partition by gender order by salary desc) as rnk
from employee_salary_dataset;

with ranked_data as (
select *,
dense_rank() over(order by salary desc) as rnk
from employee_salary_dataset
)
select *
from ranked_data
where rnk <= 2;


with rank_data as (
select *,
dense_rank() over(order by salary desc) as rnk
from employee_salary_dataset
)
select *
from rank_data
where rnk <= 2;

with rank_data as (
select *, 
dense_rank() 
over(partition by gender order by salary desc) as rnk
from employee_salary_dataset
)
select * from rank_data
where rnk <= 2;

with rank_data as (
select *,
dense_rank()
over(partition by gender order by salary desc) as rnk
from employee_salary_dataset
)
select * from rank_data
where rnk = 2;

with rank_data as (
select *, 
dense_rank() over(partition by gender order by age) as rnk
from employee_salary_dataset
)
select * from rank_data
where rnk = 2;

with base as (
select *, dense_rank() over( partition by gender order by salary) as rnk,
max(age) over(partition by gender) as max_age
from employee_salary_dataset
)
select *, max_age- age as age_difference
from base where rnk = 2;








