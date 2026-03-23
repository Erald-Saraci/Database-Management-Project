create table major(
    majorID varchar(20) PRIMARY KEY NOT NULL,
    majorName varchar(200) NOT NULL,
    degree varchar(20) NOT NULL
);

create table student(
    studentID varchar(20) PRIMARY KEY NOT NULL,
    Sname varchar(20) NOT NULL,
    surname varchar(20) NOT NULL,
    majorID varchar(20) NOT NULL,
    email varchar(200) NOT NULL UNIQUE,
    birthday date NOT NULL,
    enrollmentYear int NOT NULL,
    FOREIGN KEY(majorID) references major(majorID)
);

CREATE TABLE instructor (
    instructorID VARCHAR(20) PRIMARY KEY NOT NULL,
    name VARCHAR(50) NOT NULL,
    surname VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE not NULL,
    title VARCHAR(50) NOT NULL,
    department VARCHAR(50) not NULL
);

create table course(
    courseID varchar(20) PRIMARY KEY NOT NULL,
    courseName varchar(200) NOT NULL,
    credits int NOT NULL,
    majorID varchar(20) NOT NULL, 
    instructorID VARCHAR(20) NOT NULL,
    FOREIGN KEY (majorID) references major(majorID),
    FOREIGN key (instructorID) REFERENCES instructor(instructorid)
);

create table semester(
    semesterID varchar(20) PRIMARY KEY NOT NULL,
    semesterName varchar(20) NOT NULL,
    semesterStart date NOT NULL,
    semesterEnd date NOT NULL
);

CREATE TABLE teaching (
    teachingID varchar(20) PRIMARY KEY NOT NULL,
    instructorID varchar(20) NOT NULL,
    courseID varchar(20) NOT NULL,
    semesterID varchar(20) NOT NULL,
    FOREIGN KEY (instructorID) REFERENCES instructor(instructorID),
    FOREIGN KEY (courseID) REFERENCES course(courseID),
    FOREIGN KEY (semesterID) REFERENCES semester(semesterID)
);

create table enrollment(
    enrollmentID varchar(20) PRIMARY KEY NOT NULL,
    studentID varchar(20) NOT NULL,
    courseID varchar(20) NOT NULL,
    semesterID varchar(20) NOT NULL,
    enrollmentDate date NOT NULL,
    FOREIGN KEY (studentID) references student(studentID),
    FOREIGN KEY (courseID) references course(courseID),
    FOREIGN KEY (semesterID) references semester(semesterID)
);

create table grade(
    gradeID varchar(20) PRIMARY KEY NOT NULL,
    enrollmentID varchar(20) NOT NULL,
    finalGrade double NOT NULL,
    gradeDate date NOT NULL,
    FOREIGN KEY (enrollmentID) references enrollment(enrollmentID)
);

create table attendance(
    attendanceID varchar(20) PRIMARY KEY NOT NULL,
    enrollmentID varchar(20) NOT NULL,
    sessionDate date NOT NULL,
    attended boolean NOT NULL,
    FOREIGN KEY (enrollmentID) references enrollment(enrollmentID)
);

create table payment(
    paymentID varchar(20) PRIMARY KEY NOT NULL,
    studentID varchar(20) NOT NULL,
    semesterID varchar(20) not NULL,
    amount double NOT NULL,
    paymentDate date NOT NULL,
    paymentType varchar(20) NOT NULL,
    paid boolean NOT NULL,
    FOREIGN KEY (studentID) references student(studentID),
    foreign key (semesterID) REFERENCES semester(semesterID)
);