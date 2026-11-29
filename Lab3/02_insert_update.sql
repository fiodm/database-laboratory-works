

INSERT INTO students (group_id, first_name, last_name, email)
VALUES (1, 'Тест', 'Студент', 'test.lab3@university.ua');

SELECT *
FROM students
WHERE email = 'test.lab3@university.ua';

UPDATE students
SET email = 'test.updated@university.ua'
WHERE email = 'test.lab3@university.ua';

SELECT *
FROM students
WHERE email = 'test.updated@university.ua';
