-- Write your query below
with base as ( 
    select exam_id, 
           max(score) as max_score, 
           min(score) as min_score
    from exam 
    group by 1 
), 
final as (
select A.student_id, 
       A.exam_id, 
       A.score,  
       B.max_score, 
       B.min_score, 
       (case when A.score > B.min_score and A.score < B.max_score then 'yes' else 'no' end) as category
from exam A 
inner join base B ON A.exam_id = B.exam_id  ) 

select t.student_id,
       t.student_name 
from (
    select B.student_id, 
           B.student_name,
           count(1) as total_exams, 
           sum(case when A.category = 'yes' then 1 else 0 end) as total_yes
    from final A 
    inner join student B on A.student_id = B.student_id 
    group by 1,2 
)t
where t.total_exams = t.total_yes
order by 1 

