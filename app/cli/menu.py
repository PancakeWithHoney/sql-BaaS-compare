from app.services.course_service import CourseService
from app.services.analytics_service import AnalyticsService

def show(rows):
    if not rows:
        print("Записей нет.")
    for row in rows:
        print(" | ".join(f"{k}: {v}" for k,v in row.items()))

def run_menu():
    courses, analytics = CourseService(), AnalyticsService()
    while True:
        print("\n=== EDUCATION PLATFORM ===")
        print("1. Опубликованные курсы")
        print("2. Количество студентов по курсам")
        print("3. Средние оценки")
        print("4. Студенты с работами на доработку")
        print("0. Выход")
        choice = input("Выбор: ").strip()
        try:
            if choice == "1": show(courses.list_courses())
            elif choice == "2": show(courses.enrollment_report())
            elif choice == "3": show(analytics.average_scores())
            elif choice == "4": show(analytics.revision_report())
            elif choice == "0": break
            else: print("Нет такого пункта.")
        except Exception as exc:
            print("Ошибка:", exc)
