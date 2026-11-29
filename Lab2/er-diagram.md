
# ER-діаграма бази даних кампусу

## 1. Сутності та атрибути

У моделі використано сім сутностей:

- StudyGroup — навчальна група.
- Student — студент.
- Teacher — викладач.
- Course — навчальний курс.
- Enrollment — запис студента на курс.
- Teaching — призначення викладача.
- CoursePrerequisite — передумова курсу.

## 2. ER-діаграма

```mermaid
erDiagram
    STUDYGROUP ||--o{ STUDENT : includes

    STUDENT ||--o{ ENROLLMENT : has
    COURSE ||--o{ ENROLLMENT : includes

    TEACHER ||--o{ TEACHING : has
    COURSE ||--o{ TEACHING : assigned

    COURSE ||--o{ COURSEPREREQUISITE : has
    COURSE ||--o{ COURSEPREREQUISITE : prerequisite

    STUDYGROUP {
        int GroupID PK
        string GroupName
        string Specialty
    }

    STUDENT {
        int StudentID PK
        int GroupID FK
        string FirstName
        string LastName
        string Email
    }

    TEACHER {
        int TeacherID PK
        string FirstName
        string LastName
        string Email
    }

    COURSE {
        int CourseID PK
        string CourseName
        string Description
    }

    ENROLLMENT {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
        decimal Grade
        string Status
    }

    TEACHING {
        int TeachingID PK
        int TeacherID FK
        int CourseID FK
    }

    COURSEPREREQUISITE {
        int CourseID PK, FK
        int PrerequisiteCourseID PK, FK
    }
```

## 3. Пояснення зв'язків

| Зв'язок | Тип | Пояснення |
|---|---|---|
| StudyGroup – Student | 1:N | У групі може бути багато студентів; студент належить одній групі |
| Student – Enrollment | 1:N | Студент може мати багато записів на курси |
| Course – Enrollment | 1:N | Курс може мати багато записаних студентів |
| Teacher – Teaching | 1:N | Викладач може мати декілька призначень |
| Course – Teaching | 1:N | Курс може викладатися декількома викладачами |
| Course – CoursePrerequisite | 1:N | Курс може мати декілька передумов і бути передумовою для інших курсів |

## 4. Особливості моделі

1. Enrollment є асоціативною сутністю між Student і Course.
2. Teaching є асоціативною сутністю між Teacher і Course.
3. CoursePrerequisite представляє зв'язок курсу з іншими курсами, які є його передумовами.
4. Для CoursePrerequisite використовується складений первинний ключ із двох ідентифікаторів курсів.

## 5. Висновок

Побудовано логічну ER-модель університету із сімома сутностями. Визначено атрибути, первинні та зовнішні ключі, а також кардинальність зв'язків.

Модель є проєктним результатом і може бути використана як основа для подальшого проєктування фізичної бази даних у PostgreSQL.
