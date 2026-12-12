-- Write your query below
with base as (
select wimbledon as player_id, 
       count(1) as grand_slams_count 
from championships 
group by 1 
union all 
select fr_open as player_id, 
       count(1) as grand_slams_count 
from championships 
group by 1 
union all 
select us_open as player_id, 
       count(1) as grand_slams_count 
from championships 
group by 1 
union all 
select au_open as player_id, 
       count(1) as grand_slams_count 
from championships 
group by 1 ) 

select A.player_id, 
       B.player_name, 
       sum(A.grand_slams_count) as grand_slams_count
from base A 
inner join players B ON A.player_id = B.player_id 
group by 1 ,2 
