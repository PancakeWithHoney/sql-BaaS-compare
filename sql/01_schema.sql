CREATE DATABASE IF NOT EXISTS education_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE education_db;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS lesson_progress, reviews, submissions, assignments, enrollments, lessons, modules, courses, teachers, students, users;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE users (
 user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
 email VARCHAR(255) NOT NULL UNIQUE, full_name VARCHAR(150) NOT NULL,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE students (
 student_id BIGINT AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NOT NULL UNIQUE,
 cohort VARCHAR(50), FOREIGN KEY(user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE teachers (
 teacher_id BIGINT AUTO_INCREMENT PRIMARY KEY, user_id BIGINT NOT NULL UNIQUE,
 specialization VARCHAR(120) NOT NULL, FOREIGN KEY(user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE courses (
 course_id BIGINT AUTO_INCREMENT PRIMARY KEY, teacher_id BIGINT NOT NULL,
 title VARCHAR(200) NOT NULL, description TEXT, price DECIMAL(10,2) NOT NULL DEFAULT 0,
 published BOOLEAN NOT NULL DEFAULT FALSE, created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 CHECK(price>=0), FOREIGN KEY(teacher_id) REFERENCES teachers(teacher_id)
) ENGINE=InnoDB;
CREATE TABLE modules (
 module_id BIGINT AUTO_INCREMENT PRIMARY KEY, course_id BIGINT NOT NULL,
 title VARCHAR(200) NOT NULL, position INT NOT NULL, UNIQUE(course_id,position),
 CHECK(position>0), FOREIGN KEY(course_id) REFERENCES courses(course_id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE lessons (
 lesson_id BIGINT AUTO_INCREMENT PRIMARY KEY, module_id BIGINT NOT NULL,
 title VARCHAR(200) NOT NULL, lesson_type ENUM('video','text','quiz') NOT NULL,
 content_url TEXT, position INT NOT NULL, UNIQUE(module_id,position), CHECK(position>0),
 FOREIGN KEY(module_id) REFERENCES modules(module_id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE enrollments (
 enrollment_id BIGINT AUTO_INCREMENT PRIMARY KEY, student_id BIGINT NOT NULL, course_id BIGINT NOT NULL,
 enrolled_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 status ENUM('active','completed','cancelled') DEFAULT 'active',
 UNIQUE(student_id,course_id),
 FOREIGN KEY(student_id) REFERENCES students(student_id) ON DELETE CASCADE,
 FOREIGN KEY(course_id) REFERENCES courses(course_id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE assignments (
 assignment_id BIGINT AUTO_INCREMENT PRIMARY KEY, lesson_id BIGINT NOT NULL,
 title VARCHAR(200) NOT NULL, max_score DECIMAL(6,2) NOT NULL, deadline DATETIME NULL,
 CHECK(max_score>0), FOREIGN KEY(lesson_id) REFERENCES lessons(lesson_id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE submissions (
 submission_id BIGINT AUTO_INCREMENT PRIMARY KEY, assignment_id BIGINT NOT NULL, student_id BIGINT NOT NULL,
 attempt_no INT NOT NULL, answer_text TEXT NOT NULL, submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 status ENUM('submitted','under_review','revision_required','accepted') DEFAULT 'submitted',
 UNIQUE(assignment_id,student_id,attempt_no), CHECK(attempt_no>0),
 FOREIGN KEY(assignment_id) REFERENCES assignments(assignment_id) ON DELETE CASCADE,
 FOREIGN KEY(student_id) REFERENCES students(student_id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE reviews (
 review_id BIGINT AUTO_INCREMENT PRIMARY KEY, submission_id BIGINT NOT NULL, teacher_id BIGINT NOT NULL,
 score DECIMAL(6,2), comment TEXT NOT NULL, reviewed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
 CHECK(score IS NULL OR score>=0),
 FOREIGN KEY(submission_id) REFERENCES submissions(submission_id) ON DELETE CASCADE,
 FOREIGN KEY(teacher_id) REFERENCES teachers(teacher_id)
) ENGINE=InnoDB;
CREATE TABLE lesson_progress (
 progress_id BIGINT AUTO_INCREMENT PRIMARY KEY, student_id BIGINT NOT NULL, lesson_id BIGINT NOT NULL,
 completed BOOLEAN DEFAULT FALSE, progress_percent DECIMAL(5,2) DEFAULT 0,
 updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 UNIQUE(student_id,lesson_id), CHECK(progress_percent BETWEEN 0 AND 100),
 FOREIGN KEY(student_id) REFERENCES students(student_id) ON DELETE CASCADE,
 FOREIGN KEY(lesson_id) REFERENCES lessons(lesson_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE INDEX idx_courses_teacher ON courses(teacher_id);
CREATE INDEX idx_modules_course ON modules(course_id);
CREATE INDEX idx_lessons_module ON lessons(module_id);
CREATE INDEX idx_enrollments_student_status ON enrollments(student_id,status);
CREATE INDEX idx_submissions_assignment_student ON submissions(assignment_id,student_id);
CREATE INDEX idx_reviews_submission ON reviews(submission_id);
CREATE INDEX idx_progress_student ON lesson_progress(student_id);
