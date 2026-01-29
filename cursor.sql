
CREATE PROCEDURE ProcessStocks
AS
BEGIN
    -- Declare variables for cursor
    DECLARE @product_id INT;
    DECLARE @product_name VARCHAR(50);
    DECLARE @quantity INT;
    DECLARE @department_id INT;

    -- Declare the cursor
    DECLARE stock_cursor CURSOR FOR
        SELECT product_id, product_name, quantity, department_id
        FROM stocks;

    -- Open the cursor
    OPEN stock_cursor;

    -- Fetch the first row
    FETCH NEXT FROM stock_cursor INTO @product_id, @product_name, @quantity, @department_id;

    -- Loop through the cursor
    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Process each row (you can replace this with your specific logic)
        PRINT 'Processing Stock: ProductID=' + CAST(@product_id AS VARCHAR(10)) +
              ', ProductName=' + @product_name +
              ', Quantity=' + CAST(@quantity AS VARCHAR(10)) +
              ', DepartmentID=' + CAST(@department_id AS VARCHAR(10));

        -- Additional statements can be added here

        -- Fetch the next row
        FETCH NEXT FROM stock_cursor INTO @product_id, @product_name, @quantity, @department_id;
    END

    -- Close and deallocate the cursor
    CLOSE stock_cursor;
    DEALLOCATE stock_cursor;
END;
