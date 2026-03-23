SELECT s.studentID,s.Sname,s.surname,
ROUND(
  SUM(CASE
  WHEN g.finalGrade >= 90 THEN 4.0
  WHEN g.finalGrade >= 80 THEN 3.0
  WHEN g.finalGrade >= 70 THEN 2.0
  WHEN g.finalGrade >= 60 THEN 1.0
  ELSE 0.0
END * c.credits)/ SUM(c.credits) ,2
) as GPA
from student s 
join enrollment e on e.studentID=s.studentID
join grade g on g.enrollmentID=e.enrollmentID
join course c on e.courseID = c.courseID
group by s.studentID,s.Sname,s.surname
order by GPA DESC
limit 3;