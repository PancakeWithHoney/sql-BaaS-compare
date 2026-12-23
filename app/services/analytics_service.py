from app.repositories.analytics_repository import AnalyticsRepository

class AnalyticsService:
    def __init__(self):
        self.repository = AnalyticsRepository()
    def average_scores(self):
        return self.repository.average_scores()
    def revision_report(self):
        return self.repository.revision_report()
