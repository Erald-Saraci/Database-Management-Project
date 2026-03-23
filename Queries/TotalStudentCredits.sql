select s.studentID,s.Sname,s.surname,
SUM(c.credits) as totalCredits
from student s 
join enrollment e on e.studentID=s.studentID
join course c on e.courseID=c.courseID
where s.studentID = 'S1'
group by s.studentID,s.Sname,s.surname;