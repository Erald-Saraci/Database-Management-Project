select c.courseID,c.courseName,count(e.enrollmentID) as attentive 
from course c
join enrollment e on e.courseID=c.courseID
group by c.courseID,c.courseName
order by attentive desc
limit 1;