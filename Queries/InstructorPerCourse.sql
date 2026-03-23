SELECT i.instructorID, i.name, i.surname, c.courseID, c.courseName
FROM instructor i
JOIN teaching t ON t.instructorID = i.instructorID
JOIN course c ON t.courseID = c.courseID
WHERE i.instructorID = 'I2'
GROUP BY i.instructorID, i.name, i.surname, c.courseID, c.courseName;