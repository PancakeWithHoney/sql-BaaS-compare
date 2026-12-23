USE education_db;
-- Запускайте один раз после создания схемы на пустой БД.
INSERT INTO users(email,full_name)
WITH RECURSIVE n AS (SELECT 1 x UNION ALL SELECT x+1 FROM n WHERE x<5)
SELECT CONCAT('teacher',x,'@example.edu'),CONCAT('Преподаватель ',x) FROM n;
INSERT INTO users(email,full_name)
WITH RECURSIVE n AS (SELECT 1 x UNION ALL SELECT x+1 FROM n WHERE x<120)
SELECT CONCAT('student',x,'@example.edu'),CONCAT('Студент ',x) FROM n;
INSERT INTO teachers(user_id,specialization)
SELECT user_id,'Программирование' FROM users WHERE email LIKE 'teacher%@example.edu';
INSERT INTO students(user_id,cohort)
SELECT user_id,CONCAT('Группа ',MOD(user_id,4)+1) FROM users WHERE email LIKE 'student%@example.edu';
INSERT INTO courses(teacher_id,title,description,price,published)
SELECT teacher_id,CONCAT('Курс ',teacher_id,' — основы разработки'),'Практический курс с проверкой заданий.',49.90,TRUE FROM teachers;
INSERT INTO modules(course_id,title,position)
SELECT c.course_id,CONCAT('Модуль ',v.n),v.n FROM courses c
CROSS JOIN (SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3) v;
INSERT INTO lessons(module_id,title,lesson_type,content_url,position)
SELECT m.module_id,CONCAT('Урок ',v.n),
CASE WHEN v.n=3 THEN 'quiz' WHEN v.n=2 THEN 'text' ELSE 'video' END,
CONCAT('https://example.edu/',m.module_id,'/',v.n),v.n
FROM modules m CROSS JOIN (SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4) v;
INSERT INTO enrollments(student_id,course_id,status)
SELECT s.student_id,c.course_id,IF(MOD(s.student_id,10)=0,'completed','active')
FROM students s CROSS JOIN courses c WHERE s.student_id<=100;
INSERT INTO assignments(lesson_id,title,max_score,deadline)
SELECT lesson_id,CONCAT('Задание к уроку ',lesson_id),100,DATE_ADD(NOW(),INTERVAL 14 DAY)
FROM lessons WHERE lesson_type='quiz' OR MOD(lesson_id,2)=0;
INSERT INTO submissions(assignment_id,student_id,attempt_no,answer_text,status)
SELECT a.assignment_id,e.student_id,1,CONCAT('Ответ студента ',e.student_id),
IF(MOD(e.student_id,5)=0,'revision_required','submitted')
FROM assignments a JOIN lessons l ON l.lesson_id=a.lesson_id
JOIN modules m ON m.module_id=l.module_id JOIN enrollments e ON e.course_id=m.course_id
WHERE e.student_id<=30;
INSERT INTO reviews(submission_id,teacher_id,score,comment)
SELECT s.submission_id,c.teacher_id,IF(MOD(s.student_id,5)=0,65,85),
IF(MOD(s.student_id,5)=0,'Требуется доработка','Хорошая работа')
FROM submissions s JOIN assignments a ON a.assignment_id=s.assignment_id
JOIN lessons l ON l.lesson_id=a.lesson_id JOIN modules m ON m.module_id=l.module_id
JOIN courses c ON c.course_id=m.course_id;
INSERT INTO lesson_progress(student_id,lesson_id,completed,progress_percent)
SELECT e.student_id,l.lesson_id,MOD(e.student_id+l.lesson_id,3)=0,
IF(MOD(e.student_id+l.lesson_id,3)=0,100,50)
FROM enrollments e JOIN courses c ON c.course_id=e.course_id
JOIN modules m ON m.course_id=c.course_id JOIN lessons l ON l.module_id=m.module_id
WHERE e.student_id<=40;
