CREATE DATABASE IF NOT EXISTS it_student_db;
USE it_student_db;

CREATE TABLE IF NOT EXISTS students (
  student_id VARCHAR(15) PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  nickname VARCHAR(50),
  major VARCHAR(80) NOT NULL,
  email VARCHAR(120) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS courses (
  course_code VARCHAR(12) PRIMARY KEY,
  course_name VARCHAR(100) NOT NULL,
  credits INT NOT NULL CHECK (credits > 0)
);

CREATE TABLE IF NOT EXISTS enrollments (
  enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id VARCHAR(15) NOT NULL,
  course_code VARCHAR(12) NOT NULL,
  semester VARCHAR(10) NOT NULL,
  score DECIMAL(5,2) NOT NULL CHECK (score BETWEEN 0 AND 100),
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_code) REFERENCES courses(course_code)
);

INSERT INTO students (student_id, full_name, nickname, major, email) VALUES
('670401233110', 'Surapong Khambusdee', 'Frong', 'Information Technology', '670401233110@udru.ac.th'),
('670401233111', 'Nattapong Srisuk', 'Ton', 'Information Technology', '670401233111@udru.ac.th');

INSERT INTO courses (course_code, course_name, credits) VALUES
('IT101', 'Web Development Fundamentals', 3),
('IT102', 'Database Systems (MySQL)', 3),
('IT103', 'Python Programming', 3);

INSERT INTO enrollments (student_id, course_code, semester, score) VALUES
('670401233110', 'IT101', '2026/1', 91.50),
('670401233110', 'IT102', '2026/1', 88.00),
('670401233110', 'IT103', '2026/1', 90.00),
('670401233111', 'IT101', '2026/1', 82.00);
