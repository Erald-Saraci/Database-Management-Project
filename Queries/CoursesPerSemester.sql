select s.semesterID, c.courseID,c.courseName
from semester s 
join enrollment e on e.semesterID=s.semesterID
join course c on c.courseID=e.courseID
where s.semesterID = 'SEM1'
group by s.semesterID,c.courseID,c.courseName;