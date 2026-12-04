-- Step 5: Create the UDF
CREATE FUNCTION dbo.fn_GetFirstName (@FullName VARCHAR(100))
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @FirstName VARCHAR(50);
    SET @FirstName = LEFT(@FullName, CHARINDEX(' ', @FullName + ' ') - 1);
    RETURN @FirstName;
END;