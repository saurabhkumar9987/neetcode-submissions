select gaps.user_id, 
       MAX(gap) as biggest_window
from (
select user_id, 
       COALESCE(LEAD(visit_date) OVER (PARTITION BY user_id ORDER BY visit_date), '2021-01-01'::DATE) - visit_date AS gap 
from user_visits ) gaps 
group by 1 
