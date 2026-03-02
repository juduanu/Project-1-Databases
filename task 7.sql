-- 1. Join of at least three tables
-- Goal: Show Student name, Course title, and their Grade
SELECT s.name AS Student, c.title AS Course, e.grade AS Grade
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Section sec ON e.section_id = sec.section_id
JOIN Course c ON sec.course_code = c.course_code;

-- 2. Query containing a subquery
-- Goal: Find professors in the 'Computer Science' department
SELECT name 
FROM Professor 
WHERE dept_id = (SELECT dept_id FROM Department WHERE name = 'Computer Science');

-- 3. Group By with a Having clause
-- Goal: Find departments with more than one course
SELECT d.name, COUNT(c.course_code) AS course_count
FROM Department d
JOIN Course c ON d.dept_id = c.dept_id
GROUP BY d.name
HAVING COUNT(c.course_code) > 1;

-- 4. Complex search criterion (Multiple conditions)
-- Goal: Find students in 'CS101' for 'Fall 2025' with an 'A' or 'B'
SELECT s.name
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Section sec ON e.section_id = sec.section_id
WHERE sec.course_code = 'CS101' 
  AND sec.semester = 'Fall 2025'
  AND (e.grade = 'A' OR e.grade = 'B');

-- 5. Advanced query mechanism (CASE/WHEN)
-- Goal: Categorize classroom sizes
SELECT room_id, capacity,
  CASE 
    WHEN capacity >= 50 THEN 'Large Hall'
    ELSE 'Standard Room'
  END AS Category
FROM Classroom;