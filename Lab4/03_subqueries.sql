
SELECT
    first_name,
    last_name,
    email
FROM students
WHERE group_id = (
    SELECT group_id
    FROM study_groups
    WHERE group_name = 'ІПЗ-21'
);

SELECT
    g.group_name,
    (
        SELECT COUNT(*)
        FROM students s
        WHERE s.group_id = g.group_id
    ) AS student_count
FROM study_groups g
ORDER BY g.group_name;

SELECT
    g.group_name,
    COUNT(s.student_id) AS student_count
FROM study_groups g
LEFT JOIN students s
    ON g.group_id = s.group_id
GROUP BY g.group_id, g.group_name
HAVING COUNT(s.student_id) >= (
    SELECT AVG(group_size)
    FROM (
        SELECT
            COUNT(s2.student_id) AS group_size
        FROM study_groups g2
        LEFT JOIN students s2
            ON g2.group_id = s2.group_id
        GROUP BY g2.group_id
    ) sizes
)
ORDER BY student_count DESC, g.group_name;
