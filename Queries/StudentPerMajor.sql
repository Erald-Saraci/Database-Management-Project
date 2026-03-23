select s.studentID,s.Sname,s.surname, m.majorName
from student s 
join major m on m.majorID=s.majorID
where m.majorName like 'Software Engineering'
group by s.studentID,s.Sname,s.surname,m.majorName;