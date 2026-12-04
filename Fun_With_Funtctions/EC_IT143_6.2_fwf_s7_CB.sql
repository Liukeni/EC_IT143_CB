-- Step 7: 0 results expected test
WITH MismatchTest AS (
    SELECT ContactName
    FROM dbo.t_w3_schools_customers
    WHERE LEFT(ContactName, CHARINDEX(' ', ContactName) - 1) <> dbo.fn_GetFirstName(ContactName)
)
SELECT * FROM MismatchTest;