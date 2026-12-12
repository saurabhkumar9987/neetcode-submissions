-- Write your query below
with base as (
select B.name as department, 
       A.name as employee, 
       A.salary,
       RANK() OVER ( PARTITION BY A.department_id ORDER BY A.salary desc) as rk 
from employee A 
inner join department B ON A.department_id = B.id 
) 
select department, 
       employee, 
       salary 
from base 
where rk = 1 