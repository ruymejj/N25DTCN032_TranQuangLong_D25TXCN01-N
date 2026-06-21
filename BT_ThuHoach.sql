CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4,2),

    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);


INSERT INTO students VALUES
(1,'Nguyen Van An','Male',20),
(2,'Tran Thi Binh','Female',21),
(3,'Le Van Cuong','Male',22),
(4,'Pham Thi Dung','Female',20),
(5,'Hoang Van Em','Male',23),
(6,'Nguyen Thi Giang','Female',21),
(7,'Do Van Hung','Male',22),
(8,'Le Thi Hoa','Female',20),
(9,'Tran Van Khoa','Male',24),
(10,'Pham Thi Lan','Female',19);


INSERT INTO courses VALUES
(1,'Java',5000000),
(2,'Python',4500000),
(3,'MySQL',3500000),
(4,'ReactJS',6000000),
(5,'Testing',3000000);


INSERT INTO enrollments VALUES
(1,1,1,'2026-01-10',8.5),
(2,1,2,'2026-01-12',9.0),
(3,2,2,'2026-01-15',7.5),
(4,2,3,'2026-01-18',8.0),
(5,3,1,'2026-01-20',9.5),
(6,4,4,'2026-01-25',8.8),
(7,5,5,'2026-02-01',7.0),
(8,6,2,'2026-02-03',8.7),
(9,7,3,'2026-02-05',6.5),
(10,8,4,'2026-02-08',9.2),
(11,9,1,'2026-02-10',8.3),
(12,10,5,'2026-02-12',7.8),
(13,3,4,'2026-02-15',9.1),
(14,5,2,'2026-02-18',8.4),
(15,6,1,'2026-02-20',8.9);

-- Câu 1

SELECT * FROM students;

-- C2

SELECT
    full_name AS 'Tên sinh viên',
    age AS 'Tuổi'
FROM students;

-- C3

UPDATE students
SET age = 25
WHERE student_id = 1;

-- C4

DELETE FROM enrollments
WHERE enrollment_id = 15;

-- C5

SELECT COUNT(*) AS total_students
FROM students;

-- C6

SELECT
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score,
    AVG(score) AS average_score
FROM enrollments;

-- C7

SELECT SUM(tuition_fee) AS total_tuition_fee
FROM courses;

-- Câu8

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- C9

SELECT
    c.course_name,
    AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- c10

SELECT
    c.course_name,
    COUNT(*) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(*) > 2;

-- C11

SELECT s.*
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score =
(
    SELECT MAX(score)
    FROM enrollments
);

-- C12

SELECT s.*
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score =
(
    SELECT MIN(score)
    FROM enrollments
);

-- c13

SELECT DISTINCT s.*
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score >
(
    SELECT AVG(score)
    FROM enrollments
);

-- C14

SELECT *
FROM courses
WHERE tuition_fee =
(
    SELECT MAX(tuition_fee)
    FROM courses
);

-- C15

SELECT
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- C16

SELECT
    s.full_name,
    c.course_name,
    e.enroll_date
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- c17

SELECT
    c.course_name,
    COUNT(*) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- C18

SELECT
    c.course_name,
    AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- C19

SELECT
    c.course_name,
    COUNT(*) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_student DESC
LIMIT 1;

-- C20

SELECT
    s.student_id,
    s.full_name,
    COUNT(*) AS total_course
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
ORDER BY total_course DESC
LIMIT 1;

-- C21

SELECT
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id
WHERE e.score >
(
    SELECT AVG(e2.score)
    FROM enrollments e2
    WHERE e2.course_id = e.course_id
);

