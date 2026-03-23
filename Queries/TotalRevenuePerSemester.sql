SELECT SUM(p.amount) AS semesterRevenue
FROM payment p
JOIN enrollment e ON p.enrollmentID = e.enrollmentID
WHERE p.paid = TRUE
AND e.semesterID = 'SEM1';