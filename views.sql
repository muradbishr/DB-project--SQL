------viwes-------


CREATE VIEW StudentDetails AS
SELECT s.student_id, s.first_name, s.last_name, s.email, d.department_name, e.first_name + ' ' +
e.last_name AS advisor_name
FROM student s
JOIN departments d ON d.department_id = s.department_id
JOIN employees e ON e.employee_id = s.advisor_id



GO



CREATE VIEW CourseEnrollment AS
SELECT c.cours_id, c.cours_type, s.student_id, s.first_name, s.last_name
FROM courses c
JOIN student_course sc ON sc.course_id = c.cours_id
JOIN student s ON s.student_id = sc.student_id



GO


CREATE VIEW DepartmentStatistics AS
SELECT d.department_id, d.department_name, COUNT(s.student_id) AS student_count, AVG(g.gpa)
AS avg_gpa, COUNT(c.cours_id) AS course_count
FROM departments d
LEFT JOIN student s ON s.department_id = d.department_id
LEFT JOIN (
    SELECT sc.student_id, AVG(grade) AS gpa
    FROM student_course sc
    JOIN grades g ON g.student_id = sc.student_id AND g.course_id = sc.course_id
    GROUP BY sc.student_id
) g ON g.student_id = s.student_id
LEFT JOIN courses c ON c.department_id = d.department_id
GROUP BY d.department_id, d.department_name




GO



CREATE VIEW EmployeeSalaryReport AS
SELECT e.employee_id, e.first_name + ' ' + e.last_name AS full_name, e.job_type, e.salary
FROM employees e



GO



CREATE VIEW CourseGradeSummary AS
SELECT c.cours_id, c.cours_type, COUNT(g.student_id) AS student_count, AVG(g.grade) AS
avg_grade
FROM courses c
LEFT JOIN grades g ON g.course_id = c.cours_id
GROUP BY c.cours_id, c.cours_type



GO



CREATE VIEW CourseSchedule AS
SELECT c.cours_id, c.cours_type, e.first_name + ' ' + e.last_name AS instructor, c.start_date,
c.end_date
FROM courses c
JOIN employees e ON e.employee_id = c.instructor_id