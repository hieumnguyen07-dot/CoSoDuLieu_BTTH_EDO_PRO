CREATE DATABASE EDO_management;
USE EDO_management;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) NOT NULL
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL,
    tuition_fee DECIMAL(15, 2),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(10)
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) 
VALUES ('Nguyen Van A', 15000000),
('Tran Thi B', 18000000),
('Le Van C', 20000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) 
VALUES ('Lập trình Java IT', 1, 3, 3000000),
('Cơ sở dữ liệu IT', 1, 3, 2500000),
('Tiếng Anh giao tiếp', 2, 2, 2000000),
('Phát triển Web IT', 3, 4, 4000000),
('Kỹ năng mềm', 2, 1, 1000000),
('Cloud Computing IT', NULL, 3, 5000000);

INSERT INTO students (full_name, date_of_birth, gender)
VALUES ('S1', '2004-01-01', 'Nam'), ('S2', '2004-02-15', 'Nữ'),
('S3', '2003-05-20', 'Nam'), ('S4', '2004-11-30', 'Nữ'),
('S5', '2004-03-12', 'Nam'), ('S6', '2002-08-25', 'Nữ'),
('S7', '2004-06-18', 'Nam'), ('S8', '2003-09-10', 'Nữ'),
('S9', '2004-12-05', 'Nam'), ('S10', '2004-10-22', 'Nữ');

INSERT INTO enrollments (student_id, course_id, date, score) 
VALUES (1, 1, '2026-04-01', 8.5), (2, 1, '2026-04-01', 7.0),
(3, 2, '2026-04-02', 9.0), (4, 2, '2026-04-02', 6.5),
(5, 3, '2026-04-03', 8.0), (6, 3, '2026-04-03', 7.5),
(7, 4, '2026-04-04', 10.0), (8, 4, '2026-04-04', 5.5),
(9, 5, '2026-04-05', 9.5), (10, 5, '2026-04-05', 8.0),
(1, 2, '2026-04-06', 7.0), (2, 3, '2026-04-06', 6.0),
(3, 4, '2026-04-07', 8.5), 
(4, 1, '2026-04-07', NULL), 
(5, 4, '2026-04-08', NULL);

UPDATE teachers
SET salary = salary * 1.10
WHERE id IN (
    SELECT DISTINCT teacher_id 
    FROM courses 
    WHERE course_name LIKE '%IT%'
);