INSERT INTO major  VALUES
('M1', 'Software Engineering', 'Bachelor'),
('M2', 'Business', 'Bachelor'),
('M3', 'Computer Engineering', 'Bachelor');

INSERT INTO student VALUES
('S1', 'Denis', 'Robi', 'M1', 'drobi24@epoka.edu.al', '2002-05-10', 2021, false),
('S2', 'Erald', 'Saraci', 'M1', 'esaraci24@epoka.edu.al', '2001-11-22', 2020, false),
('S3', 'Oresti', 'Zeqollari', 'M2', 'ozeqollari24@epoka.edu.al', '2003-02-15', 2022, false),
('S4', 'Daniel', 'Salianji', 'M2', 'dsalianji24@epoka.edu.al', '2000-07-30', 2019, false),
('S5', 'Dariel', 'Hamzallari', 'M3', 'dhamzallari24@epoka.edu.al', '2002-09-18', 2021, false),
('S6', 'Denis', 'Musaraj', 'M3', 'dmusaraj24@epoka.edu.al', '2002-07-11', 2022, false);

INSERT INTO instructor VALUES
('I1', 'Alice', 'Johnson', 'ajohnson@epoka.edu.al', 'PHD' ,'Computer Science'),
('I2', 'Bob', 'Smith', 'bsmith@epoka.edu.al', 'Prof Asoc' ,'Software Engineering'),
('I3', 'Carol', 'Davis', 'cdavis@epoka.edu.al', 'Professor' ,'Business Administration'),
('I4', 'David', 'Lee', 'dlee@epoka.edu.al', 'PHD' ,'Computer Engineering'),
('I5', 'Emma', 'Wilson', 'ewilson@epoka.edu.al', 'Assistant', 'Mathematics');

INSERT INTO course VALUES
('CEN203', 'Databases', 6, 'M1'),
('CEN109', 'Algorithms', 6, 'M1'),
('CEN215', 'Object-Oriented-Programming', 5, 'M2'),
('MTH207', 'Fundementals Of Probability', 5, 'M2'),
('CEN219', 'Computer Organization', 6, 'M3');

INSERT INTO semester VALUES
('SEM1', 'Fall 2025', '2025-10-08', '2026-01-24'),
('SEM2', 'Spring 2026', '2026-02-22', '2026-06-23');

INSERT INTO teaching VALUES
('T1', 'I2', 'CEN203', 'SEM1'),
('T2', 'I2', 'CEN109', 'SEM1'),
('T3', 'I3', 'CEN215', 'SEM1'),
('T4', 'I5', 'MTH207', 'SEM1'),
('T5', 'I4', 'CEN219', 'SEM1'),
('T6', 'I2', 'CEN203', 'SEM2'),
('T7', 'I2', 'CEN109', 'SEM2'),
('T8', 'I3', 'CEN215', 'SEM2'),
('T9', 'I5', 'MTH207', 'SEM2'),
('T10', 'I4', 'CEN219', 'SEM2');

INSERT INTO enrollment VALUES
('E1', 'S1', 'CEN203', 'SEM1', '2025-10-8'),
('E2', 'S1', 'CEN109', 'SEM1', '2025-10-8'),
('E3', 'S2', 'CEN215', 'SEM1', '2025-10-8'),
('E4', 'S3', 'CEN203', 'SEM2', '2026-10-8'),
('E6', 'S6', 'CEN203', 'SEM2', '2026-10-8'),
('E5', 'S4', 'MTH207', 'SEM1', '2025-10-8');

INSERT INTO grade VALUES
('G1', 'E1',  90.0, '2025-01-15'),
('G2', 'E2',  82.5, '2025-01-16'),
('G3', 'E3',  70.0, '2025-01-14'),
('G4', 'E4',  85.7, '2025-06-01'),
('G5', 'E5',  51.6, '2025-01-13'),
('G6', 'E5',  95.5, '2025-06-02');

INSERT INTO attendance VALUES
('A1', 'E1', 'CEN203', '2024-10-05', true),
('A2', 'E1', 'CEN203', '2024-10-12', false),
('A3', 'E2', 'CEN109', '2024-10-06', true),
('A4', 'E3', 'CEN215', '2024-10-07', true),
('A5', 'E4', 'CEN203', '2025-02-20', true),
('A6', 'E6', 'CEN203', '2025-03-01', false);

-- Payment: replace semesterID with enrollmentID
INSERT INTO payment VALUES
('P1', 'S1', 'E1', 2000.00, '2024-10-01', 'Tuition', true),
('P2', 'S2', 'E3', 2000.00, '2024-10-03', 'Tuition', true),
('P3', 'S3', 'E4', 2000.00, '2025-02-20', 'Tuition', false),
('P4', 'S4', 'E5', 2000.00, '2024-09-25', 'Tuition', true),
('P5', 'S5', NULL, 2000.00, '2025-02-22', 'Tuition', false),
('P6', 'S1', 'E1', 500.00,  '2025-02-22', 'Fine',    true);