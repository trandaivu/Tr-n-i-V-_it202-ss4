create database btthss4;
use btthss4;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    instructor_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id VARCHAR(10),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    enroll_date DATE,
    
    UNIQUE (student_id, course_id),
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    
    mid_score FLOAT CHECK (mid_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    
    UNIQUE (student_id, course_id),
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
('S01', 'Nguyen Van A', '2007-01-01', 'a@gmail.com'),
('S02', 'Tran Thi B', '2007-02-02', 'b@gmail.com'),
('S03', 'Le Van C', '2007-03-03', 'c@gmail.com'),
('S04', 'Pham Thi D', '2007-04-04', 'd@gmail.com'),
('S05', 'Hoang Van E', '2007-05-05', 'e@gmail.com');

INSERT INTO Instructor VALUES
('T01', 'GV A', 't1@gmail.com'),
('T02', 'GV B', 't2@gmail.com'),
('T03', 'GV C', 't3@gmail.com'),
('T04', 'GV D', 't4@gmail.com'),
('T05', 'GV E', 't5@gmail.com');

INSERT INTO Course VALUES
('C01', 'SQL Basic', 'Học SQL cơ bản', 10, 'T01'),
('C02', 'Java Core', 'Học Java', 15, 'T02'),
('C03', 'Web Dev', 'HTML CSS JS', 12, 'T03'),
('C04', 'Python', 'Python cơ bản', 8, 'T04'),
('C05', 'Data Analysis', 'Phân tích dữ liệu', 20, 'T05');

INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
('S01', 'C01', '2026-01-01'),
('S01', 'C02', '2026-01-02'),
('S02', 'C01', '2026-01-03'),
('S03', 'C03', '2026-01-04'),
('S04', 'C04', '2026-01-05');

SET SQL_SAFE_UPDATES = 0;
UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 'S01';

UPDATE Course
SET description = 'Khóa học SQL nâng cao'
WHERE course_id = 'C01';

UPDATE Result
SET final_score = 10
WHERE student_id = 'S01' AND course_id = 'C01';

DELETE FROM Enrollment
WHERE student_id = 'S04' AND course_id = 'C04';

DELETE FROM Result
WHERE student_id = 'S04' AND course_id = 'C04';

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;