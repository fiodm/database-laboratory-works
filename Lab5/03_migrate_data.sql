
CREATE TABLE IF NOT EXISTS specialties_lab5 (
    specialty_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    specialty_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS study_groups_lab5 (
    group_id INTEGER PRIMARY KEY,
    group_name VARCHAR(100) NOT NULL,
    specialty_id INTEGER NOT NULL,
    CONSTRAINT fk_specialty_lab5
        FOREIGN KEY (specialty_id)
        REFERENCES specialties_lab5(specialty_id)
);
INSERT INTO specialties_lab5 (specialty_name)
SELECT DISTINCT specialty
FROM study_groups
WHERE specialty IS NOT NULL
ON CONFLICT (specialty_name) DO NOTHI
INSERT INTO study_groups_lab5 (
    group_id,
    group_name,
    specialty_id
)
SELECT
    g.group_id,
    g.group_name,
    sp.specialty_id
FROM study_groups g
JOIN specialties_lab5 sp
    ON g.specialty = sp.specialty_name
ON CONFLICT (group_id) DO NOTHING;
SELECT *
FROM specialties_lab5
ORDER BY specialty_id;
SELECT
    g.group_id,
    g.group_name,
    sp.specialty_name
FROM study_groups_lab5 g
JOIN specialties_lab5 sp
    ON g.specialty_id = sp.specialty_id
ORDER BY g.group_id;
