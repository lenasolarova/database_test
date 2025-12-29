INSERT INTO teacher VALUES
('T1', 'Mr Jones'),
('T2', 'Ms Parker'),
('T3', 'Mr Peters'),
('T4', 'Mrs Patel'),
('T5', 'Ms Daniels');

INSERT INTO student VALUES
(1001, 'Bob Baker', 78, 'No', '2001-08-28'),
(1002, 'Sally Davies', 55, 'Yes', '1999-10-02'),
(1003, 'Mark Hanmill', 90, 'No', '1995-06-05'),
(1004, 'Anas Ali', 70, 'No', '1980-08-03'),
(1005, 'Cheuk Yin', 45, 'Yes', '2002-05-01');


INSERT INTO board VALUES
('B1', 'BCS'),
('B2', 'EdExcel'),
('B3', 'OCR'),
('B4', 'AQA'),
('B5', 'WJEC');

INSERT INTO course VALUES
(1, 'Computer Science', 'B1', 'T1'),
(2, 'Maths', 'B2', 'T2'),
(3, 'Physics', 'B3', 'T3'),
(4, 'Maths', 'B4', 'T2'),
(5, 'Biology', 'B5', 'T4'),
(6, 'Music', 'B4', 'T5');

INSERT INTO student_enrolled VALUES
(1001, 1),
(1001, 2),
(1001, 3),
(1002, 4),
(1002, 5),
(1002, 6),
(1003, 1),
(1003, 2),
(1003, 3),
(1004, 4),
(1004, 3),
(1004, 5),
(1005, 1),
(1005, 2),
(1005, 4);


