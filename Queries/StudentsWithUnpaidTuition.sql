select s.studentID,s.Sname,s.surname
from student s 
join payment p on p.studentID=s.studentID
where p.paid = FALSE and p.paymentType LIKE 'Tuition'
group by s.studentID,s.Sname,s.surname;