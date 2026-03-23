SELECT s.studentID, s.Sname, s.surname, c.courseName
FROM student s
JOIN enrollment e ON s.studentID = e.studentID
JOIN course c ON e.courseID = c.courseID
WHERE c.courseID = 'CEN203';