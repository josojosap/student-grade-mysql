USE it_student_db;

SELECT
  s.student_id,
  s.full_name,
  c.course_code,
  c.course_name,
  e.score,
  CASE
    WHEN e.score >= 80 THEN 'A'
    WHEN e.score >= 70 THEN 'B'
    WHEN e.score >= 60 THEN 'C'
    WHEN e.score >= 50 THEN 'D'
    ELSE 'F'
  END AS letter_grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_code = e.course_code
ORDER BY s.student_id, c.course_code;

SELECT
  c.course_code,
  c.course_name,
  COUNT(e.enrollment_id) AS total_students,
  ROUND(AVG(e.score), 2) AS avg_score
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_name;
