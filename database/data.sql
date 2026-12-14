INSERT OR IGNORE INTO students (student_id, full_name, email, enrolled_on) VALUES
    (1, 'Isaac Faiyah', 'isaac.faiyah@example.edu', '2026-09-01'),
    (2, 'Simone Swaray', 'simone.swaray@example.edu', '2026-09-01'),
    (3, 'Mohammed Ali', 'mohammed.ali@example.edu', '2026-09-02');

INSERT OR IGNORE INTO courses (course_id, course_code, title, credits) VALUES
    (1, 'CS101', 'Introduction to Programming', 3),
    (2, 'DB201', 'Database Fundamentals', 4),
    (3, 'UX110', 'Introduction to User Experience', 3);

INSERT OR IGNORE INTO enrollments (student_id, course_id, grade, enrolled_on) VALUES
    (1, 1, 94, '2026-09-03'),
    (1, 2, 88, '2026-09-03'),
    (2, 2, 87, '2026-09-04'),
    (3, 3, NULL, '2026-09-04');

SELECT s.full_name, c.course_code, c.title, e.grade
FROM enrollments AS e
JOIN students AS s ON s.student_id = e.student_id
JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.student_id, c.course_id;

UPDATE students
SET email = 'simone.ortiz2@example.edu'
WHERE student_id = 2;

UPDATE enrollments
SET grade = 91
WHERE student_id = 2 AND course_id = 2;

DELETE FROM enrollments
WHERE student_id = 3 AND course_id = 3;

SELECT s.full_name, s.email, c.course_code, e.grade
FROM enrollments AS e
JOIN students AS s ON s.student_id = e.student_id
JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.student_id, c.course_id;
