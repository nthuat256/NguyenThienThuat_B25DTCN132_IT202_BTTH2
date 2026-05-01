-- 1
select c.course_id,c.course_name,t.teacher_name
from courses c
left join teachers t on c.teacher_id = t.teacher_id;

-- 2
select student_id,student_name,birth_date
from students
where year(birth_date) = 2005;

-- 3
select s.student_name,s.student_id,e.score
from enrollments e
join students s on e.student_id = s.student_id
join courses c on e.course_id = c.course_id
where c.course_name = 'lập trình web'
order by e.score desc;

-- 4 
select s.student_name,c.course_name,t.teacher_name
from enrollments e
join students s on e.student_id = s.student_id
join courses c on e.course_id = c.course_id
left join teachers t on c.teacher_id = t.teacher_id;
