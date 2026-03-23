select s.studentID,s.Sname,s.surname
from student s
left join enrollment e on e.studentID = s.studentID
where e.enrollmentID is NULL
GROUP by s.studentID,s.Sname,s.surname;