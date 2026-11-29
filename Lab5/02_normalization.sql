

SELECT
    specialty,
    COUNT(*) AS group_count
FROM study_groups
GROUP BY specialty
ORDER BY specialty;й

SELECT
    COUNT(DISTINCT specialty) AS unique_specialties
FROM study_groups;

SELECT
    specialty,
    COUNT(*) AS group_count
FROM study_groups
GROUP BY specialty
HAVING COUNT(*) > 1
ORDER BY group_count DESC;
SELECT
    group_id,
    group_name,
    specialty
FROM study_groups
ORDER BY group_id;
