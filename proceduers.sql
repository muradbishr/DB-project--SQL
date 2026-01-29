--PROCEDURES------


CREATE PROCEDURE InsertEmployee
    @employee_id INT,
    @first_name VARCHAR(50),
    @last_name VARCHAR(50)
AS
BEGIN
    BEGIN TRY
        INSERT INTO Employees (employee_id, first_name, last_name)
        VALUES (@employee_id, @first_name, @last_name)
              
    END TRY
    BEGIN CATCH

        DECLARE @errorMessage NVARCHAR(500)
        SET @errorMessage = ERROR_MESSAGE()
        RAISERROR(@errorMessage, 16, 1)

        ROLLBACK

    END CATCH
END




GO




CREATE PROCEDURE SearchStudentsByName
    @search_keyword VARCHAR(50)
AS
BEGIN
    SELECT student_id, first_name, last_name, phone_number, email, date_of_birth, gender
    FROM student
    WHERE first_name LIKE '%' + @search_keyword + '%' OR last_name LIKE '%' + @search_keyword +
'%'
END


GO


CREATE PROCEDURE GetDepartmentStocks
    @department_id INT
AS
BEGIN
    SELECT product_id, product_name, quantity
    FROM stocks
    WHERE department_id = @department_id
END




GO

CREATE PROCEDURE GetEmployeeByJobType
    @job_type VARCHAR(50)
AS
BEGIN
    SELECT employee_id, first_name, last_name, phone_number, email, date_of_birth, hire_date, gender
    FROM employees
    WHERE job_type = @job_type
END


GO

CREATE PROCEDURE DeleteEvent
    @event_id INT
AS
BEGIN
    DELETE FROM events
    WHERE event_id = @event_id
END





GO



CREATE PROCEDURE GetStudentCourses
    @student_id INT
AS
BEGIN
    SELECT c.course_id, c.course_name, e.first_name + ' ' + e.last_name AS instructor
    FROM student_course sc
    JOIN courses c ON c.course_id = sc.course_id
    JOIN employees e ON e.employee_id = c.instructor_id
    WHERE sc.student_id = @student_id
END



