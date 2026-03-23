select s.studentID,s.Sname,s.surname,c.courseName,g.finalGrade
from student s 
join enrollment e on e.studentID=s.studentID
join grade g on g.enrollmentID=e.enrollmentID
join course c on c.courseID=e.courseID
where g.finalGrade<60
group by s.studentID,s.Sname,s.surname,c.courseName,g.finalGrade;