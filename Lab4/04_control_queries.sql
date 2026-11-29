
SELECT
    'Навчальні групи' AS table_name,
    COUNT(*) AS total
FROM study_groups

UNION ALL

SELECT
    'Студенти',
    COUNT(*)
FROM students

UNION ALL

SELECT
    'Викладачі',
    COUNT(*)
FROM teachers;

SELECT
    t.first_name,
    t.last_name,
    g.group_name
FROM teachers t
CROSS JOIN study_groups g
ORDER BY t.teacher_id, g.group_id;
