-- Step 8: Next question - How to extract the LAST name?
CREATE FUNCTION dbo.fn_GetLastName (@FullName VARCHAR(100))
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @LastName VARCHAR(50);
    SET @LastName = SUBSTRING(@FullName, CHARINDEX(' ', @FullName) + 1, LEN(@FullName));
    RETURN @LastName;
END;

-- Test it
SELECT ContactName, dbo.fn_GetLastName(ContactName) AS LastName FROM dbo.t_w3_schools_customers;