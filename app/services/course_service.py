from app.repositories.course_repository import CourseRepository

class CourseService:
    def __init__(self):
        self.repository = CourseRepository()
    def list_courses(self):
        return self.repository.published_courses()
    def enrollment_report(self):
        return self.repository.enrollment_counts()
