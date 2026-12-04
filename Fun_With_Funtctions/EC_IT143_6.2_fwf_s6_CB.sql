-- Step 6: Compare UDF to Ad hoc query
SELECT 
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName) - 1) AS AdHocFirstName,
    dbo.fn_GetFirstName(ContactName) AS UDF_FirstName
FROM dbo.t_w3_schools_customers;