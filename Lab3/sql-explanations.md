
# Пояснення SQL-операторів

У лабораторній роботі розглянуто основні оператори маніпулювання даними PostgreSQL.

## 1. SELECT

Оператор SELECT використовується для отримання даних із таблиць.

Приклад:

```sql
SELECT * FROM students;
```

Для вибірки конкретного студента можна використати WHERE:

```sql
SELECT student_id, first_name, last_name, email
FROM students
WHERE student_id = 1;
```

## 2. INSERT

Оператор INSERT використовується для додавання нового запису до таблиці.

Приклад:

```sql
INSERT INTO students (group_id, first_name, last_name, email)
VALUES (1, 'Тест', 'Студент', 'test.lab3@university.ua');
```

## 3. UPDATE

Оператор UPDATE використовується для зміни наявних записів.

Приклад:

```sql
UPDATE students
SET email = 'test.updated@university.ua'
WHERE email = 'test.lab3@university.ua';
```

Умова WHERE обмежує зміну конкретним записом.

## 4. DELETE

Оператор DELETE використовується для видалення записів.

Приклад:

```sql
DELETE FROM students
WHERE email = 'savchenko@university.ua';
```

Перед видаленням рекомендується перевірити запис за допомогою SELECT.

## 5. Транзакції та ROLLBACK

Транзакція дозволяє виконати декілька операцій як одну логічну одиницю.

- BEGIN — початок транзакції.
- ROLLBACK — скасування змін поточної транзакції.
- COMMIT — підтвердження змін транзакції.

У лабораторній роботі використано ROLLBACK, щоб перевірити скасування тестового додавання запису.

## 6. COUNT та UNION ALL

COUNT(*) підраховує кількість рядків у таблиці.

UNION ALL об'єднує результати декількох SELECT без видалення повторів.

Ці оператори використано для підрахунку кількості записів у таблицях навчальних груп, студентів і викладачів.
