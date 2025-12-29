DROP TABLE IF EXISTS student_enrolled;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS board;
DROP TABLE IF EXISTS teacher;

CREATE TABLE teacher(
  teacher_id TEXT PRIMARY KEY,
  teacher_name TEXT NOT NULL
);

CREATE TABLE student(
    student_id INT PRIMARY KEY,
    student_name TEXT NOT NULL,
    exam_score INT CHECK (exam_score BETWEEN 0 AND 100),
    support TEXT CHECK (support IN ('Yes', 'No')),
    birth_date DATE NOT NULL
);

CREATE TABLE board(
    board_id TEXT PRIMARY KEY,
    board_name TEXT NOT NULL
);

CREATE TABLE course(
    course_id INT PRIMARY KEY,
    course_name TEXT NOT NULL,
    board_id TEXT NOT NULL,
    teacher_id TEXT NOT NULL,
    FOREIGN KEY (board_id) REFERENCES board(board_id),
    FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
);

CREATE TABLE student_enrolled(
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);
