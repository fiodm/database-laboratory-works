

SELECT COUNT(*) AS total_students
FROM students;
SELECT
    g.group_name,
    COUNT(s.student_id) AS student_count
FROM study_groups g
LEFT JOIN students s
    ON g.group_id = s.group_id
GROUP BY g.group_id, g.group_name
ORDER BY g.group_name;
SELECT
    g.group_name,
    COUNT(s.student_id) AS student_count
FROM study_groups g
LEFT JOIN students s
    ON g.group_id = s.group_id
GROUP BY g.group_id, g.group_name
HAVING COUNT(s.student_id) >= 1
ORDER BY student_count DESC;

SELECT
    MIN(group_size) AS min_students,
    MAX(group_size) AS max_students,
    ROUND(AVG(group_size), 2) AS avg_students,
    SUM(group_size) AS total_students
FROM (
    SELECT
        COUNT(s.student_id) AS group_size
    FROM study_groups g
    LEFT JOIN students s
        ON g.group_id = s.group_id
    GROUP BY g.group_id
) AS group_statistics;
