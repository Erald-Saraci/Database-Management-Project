select s.studentID,s.Sname,s.surname,p.paymentID,p.amount,p.paymentDate,p.paymentType
from student s
join payment p on s.studentID=p.studentID
where p.paid = TRUE and s.studentID like 'S1'
group by s.studentID,s.Sname,s.surname,p.paymentID,p.amount,p.paymentType,p.paymentDate;