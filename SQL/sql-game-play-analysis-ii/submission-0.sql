-- Write your query below
with first_login as ( 
    select player_id, 
           min(event_date) as first_login 
    from activity 
    group by 1
)

select A.player_id, 
       A.device_id 
from activity A 
inner join first_login B ON A.player_id = B.player_id and A.event_date = B.first_login