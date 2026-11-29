
# Інструкція з налаштування Docker

## 1. Підготовка

Перед початком роботи необхідно:
- встановити Docker Desktop;
- запустити Docker Desktop;
- перевірити наявність Docker Compose.

Команда перевірки:

```bash
docker compose version
```

## 2. Налаштування змінних середовища

Скопіювати `.env.example` у `.env` та встановити власні паролі.

Файл `.env` не потрібно завантажувати в GitHub.

## 3. Запуск контейнерів

У терміналі перейти до папки з docker-compose.yml та виконати:

```bash
docker compose up -d
```

Перевірити стан контейнерів:

```bash
docker compose ps
```

Мають бути запущені два сервіси:
- postgres — PostgreSQL 16;
- pgadmin — графічний інтерфейс керування базою даних.

## 4. Підключення до pgAdmin

Відкрити браузер:

http://localhost:8080

Увійти за адресою електронної пошти та паролем, зазначеними у `.env`.

Для реєстрації сервера PostgreSQL використати такі параметри:

- Name: Local PostgreSQL
- Host: postgres
- Port: 5432
- Maintenance database: postgres
- Username: postgres
- Password: значення POSTGRES_PASSWORD із `.env`

## 5. Створення таблиці та додавання даних

У pgAdmin відкрити Query Tool та виконати SQL-команди з файлу `lab2.sql`.

Для перевірки результату використати:

```sql
SELECT * FROM students;
```

У таблиці повинні відображатися три записи.

## 6. Перевірка збереження даних

Зупинити контейнери:

```bash
docker compose down
```

Повторно запустити:

```bash
docker compose up -d
```

Перевірити стан:

```bash
docker compose ps
```

Після повторного підключення до PostgreSQL виконати:

```sql
SELECT * FROM students;
```

Дані повинні залишитися доступними завдяки іменованому тому `pgdata`.

**Увага:** команда `docker compose down -v` видаляє томи, тому її не слід використовувати під час перевірки збереження даних.
