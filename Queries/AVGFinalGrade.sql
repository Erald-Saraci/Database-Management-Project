select c.courseID,c.courseName,
AVG(g.finalGrade) as avgGrade
from grade g 
join enrollment e on e.enrollmentID=g.enrollmentID
join course c on e.courseID=c.courseID
group by c.courseID,c.courseName;