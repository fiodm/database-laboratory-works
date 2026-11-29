
SELECT
    COUNT(*) AS total_groups,
    COUNT(sp.specialty_id) AS linked_groups,
    COUNT(*) - COUNT(sp.specialty_id) AS missing_links
FROM study_groups_lab5 g
LEFT JOIN specialties_lab5 sp
    ON g.specialty_id = sp.specialty_id;


SELECT
    g.group_id,
    g.group_name,
    g.specialty_id
FROM study_groups_lab5 g
LEFT JOIN specialties_lab5 sp
    ON g.specialty_id = sp.specialty_id
WHERE sp.specialty_id IS NULL;

SELECT
    'specialties_lab5' AS table_name,
    COUNT(*) AS total
FROM specialties_lab5

UNION ALL

SELECT
    'study_groups_lab5',
    COUNT(*)
FROM study_groups_lab5;
SELECT
    tc.constraint_name,
    tc.constraint_type,
    kcu.column_name,
    ccu.table_name AS referenced_table,
    ccu.column_name AS referenced_column
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
   AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage ccu
    ON tc.constraint_name = ccu.constraint_name
   AND tc.table_schema = ccu.table_schema
WHERE tc.table_schema = 'public'
  AND tc.table_name = 'study_groups_lab5'
  AND tc.constraint_type = 'FOREIGN KEY';
