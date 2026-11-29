
# ER-діаграма після рефакторингу довідника спеціальностей

## 1. Опис моделі

У межах лабораторної роботи створено дві нові таблиці:

- specialties_lab5 — довідник спеціальностей;
- study_groups_lab5 — навчальні групи з посиланнями на довідник.

Початкові таблиці students, study_groups і teachers залишилися без змін.

## 2. ER-діаграма

```mermaid
erDiagram
    SPECIALTIES_LAB5 ||--o{ STUDY_GROUPS_LAB5 : contains

    STUDY_GROUPS ||--o{ STUDENTS : includes

    SPECIALTIES_LAB5 {
        int specialty_id PK
        string specialty_name UK
    }

    STUDY_GROUPS_LAB5 {
        int group_id PK
        string group_name
        int specialty_id FK
    }

    STUDY_GROUPS {
        int group_id PK
        string group_name
        string specialty
    }

    STUDENTS {
        int student_id PK
        int group_id FK
        string first_name
        string last_name
        string email
    }

    TEACHERS {
        int teacher_id PK
        string first_name
        string last_name
        string email
    }
```

## 3. Пояснення зв'язків

| Зв'язок | Тип | Пояснення |
|---|---|---|
| specialties_lab5 – study_groups_lab5 | 1:N | Одна спеціальність може бути пов'язана з багатьма навчальними групами |
| study_groups – students | 1:N | Одна навчальна група може містити багато студентів |

## 4. Ключі

### specialties_lab5
- specialty_id — первинний ключ;
- specialty_name — унікальне поле.

### study_groups_lab5
- group_id — первинний ключ;
- specialty_id — зовнішній ключ на specialties_lab5.specialty_id.

### Початкові таблиці
- students.student_id — первинний ключ;
- students.group_id — зовнішній ключ на study_groups.group_id;
- study_groups.group_id — первинний ключ;
- teachers.teacher_id — первинний ключ.

## 5. Примітка

Зв'язок students зі study_groups_lab5 не створювався. Початкова таблиця students продовжує використовувати study_groups.

## 6. Висновок

Оновлена ER-модель демонструє винесення назв спеціальностей в окремий довідник та зв'язок довідника з навчальними групами через зовнішній ключ.
