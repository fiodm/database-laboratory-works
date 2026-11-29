
BEGIN;

INSERT INTO students (group_id, first_name, last_name, email)
VALUES (1, 'Тест', 'Транзакція', 'test.transaction@university.ua');

SELECT *
FROM students
WHERE email = 'test.transaction@university.ua';
ROLLBACK;
SELECT *
FROM students
WHERE email = 'test.transaction@university.ua';
