-- Write your query below
with base as (
select B.product_name, 
       B.product_id, 
       A.order_id,
       A.order_date, 
       RANK() OVER (PARTITION BY A.product_id ORDER BY A.order_date DESC) as rk 
from orders A 
inner join products B ON A.product_id = B.product_id 
) 

select product_name, 
       product_id, 
       order_id, 
       order_date
from base
where rk = 1 
order by 1 , 2 , 3 