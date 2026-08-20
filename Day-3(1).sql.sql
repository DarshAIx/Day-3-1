-- Create Department Table
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL
);

-- Create Courses Table
CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Create Students Table
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    department TEXT,
    cgpa REAL
);

INSERT INTO departments VALUES (1, 'Computer Science');
INSERT INTO departments VALUES (2, 'Information Science');
INSERT INTO departments VALUES (3, 'Electronics');
INSERT INTO departments VALUES (4, 'Mechanical');

INSERT INTO courses VALUES (101, 'Database Management Systems', 1);
INSERT INTO courses VALUES (102, 'Data Structures', 1);
INSERT INTO courses VALUES (103, 'Computer Networks', 2);
INSERT INTO courses VALUES (104, 'Digital Electronics', 3);
INSERT INTO courses VALUES (105, 'Thermodynamics', 4);

INSERT INTO students VALUES (1, 'Rahul', 19, 'Computer Science', 8.7);
INSERT INTO students VALUES (2, 'Priya', 20, 'Information Science', 9.1);
INSERT INTO students VALUES (3, 'Arjun', 19, 'Electronics', 7.8);
INSERT INTO students VALUES (4, 'Sneha', 21, 'Computer Science', 8.9);
INSERT INTO students VALUES (5, 'Kiran', 20, 'Mechanical', 7.5);
INSERT INTO students VALUES (6, 'Divya', 19, 'Information Science', 9.3);
INSERT INTO students VALUES (7, 'Rohit', 22, 'Electronics', 8.1);
INSERT INTO students VALUES (8, 'Anjali', 20, 'Computer Science', 9.0);
INSERT INTO students VALUES (9, 'Vikram', 21, 'Mechanical', 7.9);
INSERT INTO students VALUES (10, 'Pooja', 19, 'Information Science', 8.8);

SELECT * FROM departments;

SELECT * FROM courses;

SELECT * FROM students;

SELECT * FROM students;

SELECT name, cgpa FROM students;

SELECT * FROM students
WHERE cgpa > 8.0;

SELECT COUNT(*) AS Total_Students
FROM students;

SELECT AVG(cgpa) AS Average_CGPA
FROM students;

SELECT MAX(cgpa) AS Highest_CGPA
FROM students;

SELECT MIN(cgpa) AS Lowest_CGPA
FROM students;

SELECT SUM(cgpa) AS Total_CGPA
FROM students;

SELECT department, COUNT(*) AS Student_Count
FROM students
GROUP BY department;

SELECT department, AVG(cgpa) AS Average_CGPA
FROM students
GROUP BY department;

SELECT COUNT(*) FROM students;

SELECT AVG(cgpa) FROM students;

SELECT MAX(cgpa) FROM students;

SELECT MIN(cgpa) FROM students;

SELECT SUM(cgpa) FROM students;