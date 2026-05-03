CREATE DATABASE EduPro;
USE EduPro;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    salary DECIMAL(10, 2)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    date_of_birth DATE,
    gender VARCHAR(10)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150),
    teacher_id INT,
    credits INT,
    tuition_fee DECIMAL(10, 2),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    date DATE,
    score DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A', 15000000),
('Tran Thi B', 12000000),
('Le Van C', 14000000);

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Pham Van D', '2003-01-15', 'Nam'),
('Hoang Thi E', '2004-05-22', 'Nu'),
('Vu Van F', '2002-09-10', 'Nam'),
('Dang Thi G', '2003-11-05', 'Nu'),
('Bui Van H', '2004-02-28', 'Nam'),
('Do Thi I', '2003-07-14', 'Nu'),
('Ngo Van K', '2002-12-01', 'Nam'),
('Duong Thi L', '2004-08-19', 'Nu'),
('Ly Van M', '2003-04-25', 'Nam'),
('Dao Thi N', '2004-10-30', 'Nu');

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('IT Co ban', 1, 3, 3000000),
('Toan roi rac', 2, 3, 2500000),
('IT Nang cao', 1, 4, 4000000),
('Tieng Anh', 3, 2, 2000000),
('Cau truc du lieu', 1, 3, 3500000),
('Ky nang mem', NULL, 2, 1500000);

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1, 1, '2023-09-01', 8.5),
(2, 1, '2023-09-01', 9.0),
(3, 2, '2023-09-02', 7.5),
(4, 3, '2023-09-02', 8.0),
(5, 4, '2023-09-03', 6.5),
(6, 5, '2023-09-03', 9.5),
(7, 6, '2023-09-04', 8.0),
(8, 1, '2023-09-04', 7.0),
(9, 2, '2023-09-05', 8.5),
(10, 3, '2023-09-05', 9.0),
(1, 4, '2023-09-06', 7.5),
(2, 5, '2023-09-06', 8.0),
(3, 6, '2023-09-07', 8.5),
(4, 1, '2023-09-07', NULL),
(5, 2, '2023-09-08', NULL);

SELECT * FROM students 
WHERE date_of_birth > (SELECT date_of_birth FROM students WHERE id = 1);

SELECT s.full_name, e.score
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'IT Co ban'
AND e.score = (
    SELECT MAX(score) 
    FROM enrollments e2 
    JOIN courses c2 ON e2.course_id = c2.id 
    WHERE c2.course_name = 'IT Co ban'
);

SELECT * FROM students 
WHERE id NOT IN (SELECT student_id FROM enrollments);

DELETE FROM enrollments 
WHERE course_id = (SELECT id FROM courses WHERE course_name = 'IT Co ban');

DELETE FROM courses 
WHERE course_name = 'IT Co ban';

SELECT 
    t.full_name AS Ten_GV, 
    COUNT(c.id) AS So_Luong_Khoa_Hoc
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

SELECT 
    c.course_name AS Ten_Khoa_Hoc, 
    SUM(c.tuition_fee) AS Tong_Doanh_Thu
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name;

SELECT 
    s.full_name AS Ten_Sinh_Vien, 
    COUNT(e.course_id) AS So_Luong_Mon_Hoc
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.full_name
HAVING COUNT(e.course_id) >= 3;

SELECT 
    c.course_name AS Ten_Khoa_Hoc, 
    ROUND(AVG(e.score), 2) AS Diem_Trung_Binh
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5.0;