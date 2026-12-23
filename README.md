# Education Platform (MySQL + Python + Back4app)
Требуется MySQL 8+, Python 3 и PyCharm.

## SQL
В MySQL Workbench выполните по порядку:
1. sql/01_schema.sql
2. sql/02_seed.sql
3. sql/03_queries.sql

## Python
Откройте корневую папку проекта в PyCharm. Установите зависимости:
`pip install -r requirements.txt`
Скопируйте `.env.example` в `.env`, заполните параметры MySQL и запустите `app/main.py` из корня проекта.

Архитектура: config — настройки; database — соединение и общий доступ к данным; repositories — SQL; services — бизнес-логика; cli — интерфейс; main.py — точка входа.

Back4app будет настроен отдельно на втором этапе: Parse-классы, Pointer-связи, импорт данных, REST API/Cloud Code.
