select c.courseID, c.courseName,g.finalgrade,e.enrollmentID
from course c
join enrollment e on e.courseID=c.courseID
join grade g on g.enrollmentID=e.enrollmentID
where c.courseID = 'CEN203'
group by e.enrollmentID,c.courseID,c.courseName,g.finalGrade
order by g.finalGrade DESC 
limit 1;