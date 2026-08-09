-- find the highest scoring std from each dept

select * from (
select s_id,s_name,s_dept_id,s_marks,
row_number() over (partition by s_dept_id order by s_marks desc) as hs_students
from students
) h where hs_students=1;

-- find the top 2 students from each department

select * from(
select s_id,s_name,s_dept_id,s_marks,
row_number() over (partition by s_dept_id order by s_marks) as top2_std
from students
) t where top2_std <= 2;


-- find the second highest scoring student from each department

select * from(
select s_id,s_name,s_marks,s_dept_id,
dense_rank() over (partition by s_dept_id order by s_marks desc) as sec_rank
from students) s where sec_rank = 2;