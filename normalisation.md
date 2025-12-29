# Database Normalisation

---

## Original Table (Unnormalised)

| Student Number | Student Name  | Exam Score | Support | Date of Birth | Course Name                    | Exam Boards        | Teacher Name                  |
|---------------|---------------|------------|---------|---------------|--------------------------------|--------------------|-------------------------------|
| 1001 | Bob Baker | 78 | No  | 25/08/2001 | Computer Science, Maths, Physics | BCS, EdExcel, OCR | Mr Jones, Ms Parker, Mr Peters |
| 1002 | Sally Davies | 55 | Yes | 02/10/1999 | Maths, Biology, Music | AQA, WJEC, AQA | Ms Parker, Mrs Patel, Ms Daniels |
| 1003 | Mark Hanmill | 90 | No  | 05/06/1995 | Computer Science, Maths, Physics | BCS, EdExcel, OCR | Mr Jones, Ms Parker, Mr Peters |
| 1004 | Anas Ali | 70 | No  | 03/08/1980 | Maths, Physics, Biology | AQA, OCR, WJEC | Ms Parker, Mr Peters, Mrs Patel |
| 1005 | Cheuk Yin | 45 | Yes | 01/05/2002 | Computer Science, Maths, Music | BCS, EdExcel, AQA | Mr Jones, Ms Parker, Ms Daniels |

---

## First Normal Form (1NF)

**Actions taken:**
- Identified primary key (`Student Number`)
- Removed repeating groups
- Ensured all values are atomic
- Moved course-related data into a separate table
- Created a junction table for the many-to-many relationship

---

### STUDENT

| Student Number (PK) | Student Name | Exam Score | Support | Date of Birth |
|--------------------|--------------|------------|---------|---------------|
| 1001 | Bob Baker | 78 | No | 25/08/2001 |
| 1002 | Sally Davies | 55 | Yes | 02/10/1999 |
| 1003 | Mark Hanmill | 90 | No | 05/06/1995 |
| 1004 | Anas Ali | 70 | No | 03/08/1980 |
| 1005 | Cheuk Yin | 45 | Yes | 01/05/2002 |

---

### COURSE

| Course ID (PK) | Course Name | Exam Board | Teacher Name |
|---------------|------------|------------|--------------|
| 1 | Computer Science | BCS | Mr Jones |
| 2 | Maths | EdExcel | Ms Parker |
| 3 | Physics | OCR | Mr Peters |
| 4 | Maths | AQA | Ms Parker |
| 5 | Biology | WJEC | Mrs Patel |
| 6 | Music | AQA | Ms Daniels |

---

### STUDENT_COURSE

| Student Number | Course ID |
|---------------|-----------|
| 1001 | 1 |
| 1001 | 2 |
| 1001 | 3 |
| 1002 | 4 |
| 1002 | 5 |
| 1002 | 6 |
| 1003 | 1 |
| 1003 | 2 |
| 1003 | 3 |
| 1004 | 4 |
| 1004 | 3 |
| 1004 | 5 |
| 1005 | 1 |
| 1005 | 2 |
| 1005 | 4 |

---

## Second Normal Form (2NF)

- No composite primary keys are used in the STUDENT or COURSE tables
- Therefore, there are no partial dependencies
- The database already satisfies 2NF

---

## Third Normal Form (3NF)

**Actions taken:**
- Removed transitive dependencies
- Replaced string identifiers with surrogate keys
- Separated repeating teacher and exam board data into their own tables

---

### TEACHER

| TeacherID (PK) | TeacherName |
|---------------|-------------|
| T1 | Mr Jones |
| T2 | Ms Parker |
| T3 | Mr Peters |
| T4 | Mrs Patel |
| T5 | Ms Daniels |

---

### BOARD

| ExamBoardID (PK) | ExamBoardName |
|-----------------|---------------|
| B1 | BCS |
| B2 | EdExcel |
| B3 | OCR |
| B4 | AQA |
| B5 | WJEC |

---

### COURSE (3NF)

| CourseID (PK) | CourseName | ExamBoardID (FK) | TeacherID (FK) |
|---------------|------------|------------------|---------------|
| 1 | Computer Science | B1 | T1 |
| 2 | Maths | B2 | T2 |
| 3 | Physics | B3 | T3 |
| 4 | Maths | B4 | T2 |
| 5 | Biology | B5 | T4 |
| 6 | Music | B4 | T5 |

---

### STUDENT_COURSE (Unchanged)

| Student Number | Course ID |
|---------------|-----------|
| 1001 | 1 |
| 1001 | 2 |
| 1001 | 3 |
| 1002 | 4 |
| 1002 | 5 |
| 1002 | 6 |
| 1003 | 1 |
| 1003 | 2 |
| 1003 | 3 |
| 1004 | 4 |
| 1004 | 3 |
| 1004 | 5 |
| 1005 | 1 |
| 1005 | 2 |
| 1005 | 4 |

---

### STUDENT (Final Form)

| Student Number (PK) | Student Name | Exam Score | Support | Date of Birth |
|--------------------|--------------|------------|---------|---------------|
| 1001 | Bob Baker | 78 | No | 25/08/2001 |
| 1002 | Sally Davies | 55 | Yes | 02/10/1999 |
| 1003 | Mark Hanmill | 90 | No | 05/06/1995 |
| 1004 | Anas Ali | 70 | No | 03/08/1980 |
| 1005 | Cheuk Yin | 45 | Yes | 01/05/2002 |
