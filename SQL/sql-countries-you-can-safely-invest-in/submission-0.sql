-- Write your query below
with base as (
select A.id, 
       A.name, 
       A.phone_number, 
       SUBSTR(A.phone_number,0,4) as country_code
from person A 

), 
global_data as (
select A.*, 
       B.name as country, 
       C.duration  
from base A 
inner join country B ON A.country_code = B.country_code 
inner join calls C ON A.id = C.caller_id 
), 
global_avg as (
    select AVG(duration) as global_avg
    from global_data
), 
country_avg as ( 
    select country, 
           AVG(duration) as avg_call
    from global_data 
    group by 1 
)

select country_avg.country
from country_avg, global_avg 
where avg_call > global_avg


