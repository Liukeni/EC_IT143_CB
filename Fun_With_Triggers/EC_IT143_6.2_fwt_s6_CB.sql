-- Step 6: Next question - How do I track WHO modified it?
ALTER TRIGGER trg_UpdateLastModifiedDate
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    UPDATE t
    SET t.LastModifiedDate = GETDATE(),
        t.LastModifiedBy = SUSER_NAME()
    FROM dbo.t_w3_schools_customers t
    INNER JOIN inserted i ON t.CustomerID = i.CustomerID;
END;

-- Test it
UPDATE dbo.t_w3_schools_customers
SET City = 'Berlin Final'
WHERE CustomerID = 1;

SELECT CustomerID, City, LastModifiedDate, LastModifiedBy FROM dbo.t_w3_schools_customers WHERE CustomerID = 1;