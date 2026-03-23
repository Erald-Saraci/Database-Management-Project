select s.studentID,s.Sname,s.surname,c.courseID,c.coursename,
ROUND( SUM(case when a.attended= TRUE then 1 else 0 end)*100 / COUNT(a.attendanceID),2) as attendancePrecentage
from student s
join enrollment e on e.studentID=s.studentID
join course c on c.courseID = e.courseID
join attendance a on a.enrollmentID=e.enrollmentID
GROUP by s.studentID,s.Sname,s.surname,c.courseID,c.courseName
having attendancePrecentage=100;