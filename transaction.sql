
CREATE PROCEDURE InsertStudentData
    @student_id INT,
    @first_name VARCHAR(50),
    @last_name VARCHAR(50),
    @phone_number VARCHAR(20),
    @email VARCHAR(50),
    @date_of_birth DATE,
    @gender VARCHAR(10),
    @advisor_id INT,
    @department_id INT
AS
BEGIN
    -- Declare a variable to track success or failure
    DECLARE @Success BIT = 1;

    -- Start the transaction
    BEGIN TRANSACTION;

    -- Insert into the student table
    INSERT INTO student (student_id, first_name, last_name, phone_number, email, date_of_birth, gender, advisor_id, department_id)
    VALUES (@student_id, @first_name, @last_name, @phone_number, @email, @date_of_birth, @gender, @advisor_id, @department_id);

    -- Check for errors in the previous statement
    IF @@ERROR <> 0
    BEGIN
        SET @Success = 0;
    END

    -- Additional statements can be added here

    -- Commit or rollback the transaction based on success
    IF @Success = 1
    BEGIN
        COMMIT;
        SELECT 'Transaction Successful' AS Result;
    END
    ELSE
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Failed' AS Result;
    END
END;
