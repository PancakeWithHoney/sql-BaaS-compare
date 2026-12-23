from app.database.mysql_repository import MySQLRepository

class CourseRepository:
    def __init__(self):
        self.db = MySQLRepository()

    def published_courses(self):
        return self.db.fetch_all(
            "SELECT course_id,title,price FROM courses WHERE published=TRUE ORDER BY title"
        )

    def enrollment_counts(self):
        return self.db.fetch_all(
            """SELECT c.title,COUNT(e.enrollment_id) students_count
            FROM courses c LEFT JOIN enrollments e ON e.course_id=c.course_id
            GROUP BY c.course_id,c.title ORDER BY c.title"""
        )
