
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
);


INSERT INTO students (first_name, last_name, email)
VALUES
    ('Іван', 'Петренко', 'ivan@example.com'),
    ('Марія', 'Коваленко', 'maria@example.com'),
    ('Олександр', 'Шевченко', 'oleksandr@example.com');


SELECT * FROM students;
