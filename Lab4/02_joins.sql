
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    g.group_name
FROM students s
INNER JOIN study_groups g
    ON s.group_id = g.group_id
ORDER BY s.student_id;

SELECT
    g.group_name,
    s.first_name,
    s.last_name
FROM study_groups g
LEFT JOIN students s
    ON g.group_id = s.group_id
ORDER BY g.group_name;
SELECT
    g.group_name,
    s.first_name,
    s.last_name
FROM students s
RIGHT JOIN study_groups g
    ON s.group_id = g.group_id
ORDER BY g.group_name;
