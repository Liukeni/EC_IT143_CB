-- Step 4: Create the Trigger (Date)
CREATE TRIGGER trg_UpdateLastModifiedDate
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    UPDATE t
    SET t.LastModifiedDate = GETDATE()
    FROM dbo.t_w3_schools_customers t
    INNER JOIN inserted i ON t.CustomerID = i.CustomerID;
END;