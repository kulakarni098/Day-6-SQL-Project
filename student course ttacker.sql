CREATE TABLE Enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
INSERT INTO Students VALUES
(1, 'Anu', 'anu@gmail.com', 2),
(2, 'Ravi', 'ravi@gmail.com', 2),
(3, 'Priya', 'priya@gmail.com', 3),
(4, 'Kiran', 'kiran@gmail.com', 2),
SELECT Students.name, Courses.course_name
FROM Enrollments
JOIN Students ON Enrollments.student_id = Students.student_id
JOIN Courses ON Enrollments.courseid = Courses.course_id;
