from app.database.mysql_repository import MySQLRepository

class AnalyticsRepository:
    def __init__(self):
        self.db = MySQLRepository()

    def average_scores(self):
        return self.db.fetch_all(
            """SELECT c.title,COUNT(r.review_id) reviewed_count,ROUND(AVG(r.score),2) average_score
            FROM courses c JOIN modules m ON m.course_id=c.course_id
            JOIN lessons l ON l.module_id=m.module_id JOIN assignments a ON a.lesson_id=l.lesson_id
            LEFT JOIN submissions s ON s.assignment_id=a.assignment_id
            LEFT JOIN reviews r ON r.submission_id=s.submission_id
            GROUP BY c.course_id,c.title"""
        )

    def revision_report(self):
        return self.db.fetch_all(
            """SELECT u.full_name,COUNT(*) revision_count
            FROM submissions s JOIN students st ON st.student_id=s.student_id
            JOIN users u ON u.user_id=st.user_id WHERE s.status='revision_required'
            GROUP BY u.full_name HAVING COUNT(*)>2 ORDER BY revision_count DESC"""
        )
