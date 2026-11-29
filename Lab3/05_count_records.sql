
SELECT 'Навчальні групи' AS table_name, COUNT(*) AS total
FROM study_groups

UNION ALL

SELECT 'Студенти', COUNT(*)
FROM students

UNION ALL

SELECT 'Викладачі', COUNT(*)
FROM teachers;
