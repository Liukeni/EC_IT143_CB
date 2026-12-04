-- Step 5: Test the trigger
UPDATE dbo.t_w3_schools_customers
SET City = 'Berlin Updated'
WHERE CustomerID = 1;

SELECT CustomerID, City, LastModifiedDate FROM dbo.t_w3_schools_customers WHERE CustomerID = 1;