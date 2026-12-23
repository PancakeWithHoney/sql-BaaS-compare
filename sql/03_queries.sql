USE education_db;
-- 1. Студенты с более чем двумя работами на доработку в курсе.
SELECT u.full_name,c.title,COUNT(*) AS tasks_to_revise
FROM submissions s JOIN students st ON st.student_id=s.student_id
JOIN users u ON u.user_id=st.user_id JOIN assignments a ON a.assignment_id=s.assignment_id
JOIN lessons l ON l.lesson_id=a.lesson_id JOIN modules m ON m.module_id=l.module_id
JOIN courses c ON c.course_id=m.course_id
WHERE s.status='revision_required'
GROUP BY u.full_name,c.title HAVING COUNT(*)>2;
-- 2. Средний балл и число проверенных работ по курсам.
SELECT c.title,COUNT(r.review_id) reviewed_count,ROUND(AVG(r.score),2) average_score
FROM courses c JOIN modules m ON m.course_id=c.course_id JOIN lessons l ON l.module_id=m.module_id
JOIN assignments a ON a.lesson_id=l.lesson_id LEFT JOIN submissions s ON s.assignment_id=a.assignment_id
LEFT JOIN reviews r ON r.submission_id=s.submission_id
GROUP BY c.course_id,c.title;
-- 3. Прогресс студентов по курсам.
SELECT u.full_name,c.title,ROUND(AVG(lp.progress_percent),2) course_progress
FROM lesson_progress lp JOIN students st ON st.student_id=lp.student_id
JOIN users u ON u.user_id=st.user_id JOIN lessons l ON l.lesson_id=lp.lesson_id
JOIN modules m ON m.module_id=l.module_id JOIN courses c ON c.course_id=m.course_id
GROUP BY st.student_id,u.full_name,c.course_id,c.title;
-- 4. Курсы без отправленных работ.
SELECT c.course_id,c.title FROM courses c WHERE NOT EXISTS(
 SELECT 1 FROM modules m JOIN lessons l ON l.module_id=m.module_id
 JOIN assignments a ON a.lesson_id=l.lesson_id JOIN submissions s ON s.assignment_id=a.assignment_id
 WHERE m.course_id=c.course_id);
-- 5. Последняя попытка студента по каждому заданию.
SELECT s.assignment_id,s.student_id,s.attempt_no,s.status,s.submitted_at
FROM submissions s JOIN (
 SELECT assignment_id,student_id,MAX(attempt_no) max_attempt
 FROM submissions GROUP BY assignment_id,student_id
) x ON x.assignment_id=s.assignment_id AND x.student_id=s.student_id AND x.max_attempt=s.attempt_no;
