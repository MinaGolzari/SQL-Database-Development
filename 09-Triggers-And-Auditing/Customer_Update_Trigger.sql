-- Audit trigger: logs CustomerName and CreditLimit changes
-- Run Audit_Table.sql in this folder first

CREATE OR ALTER TRIGGER Sales.tr_Customers_Audit_Update
ON Sales.Customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.CustomerAudit (CustomerID, ColumnName, OldValue, NewValue, ActionType)
    SELECT d.CustomerID, N'CustomerName', d.CustomerName, i.CustomerName, N'UPDATE'
    FROM deleted d
    JOIN inserted i ON d.CustomerID = i.CustomerID
    WHERE ISNULL(d.CustomerName, N'') <> ISNULL(i.CustomerName, N'');

    INSERT INTO dbo.CustomerAudit (CustomerID, ColumnName, OldValue, NewValue, ActionType)
    SELECT
        d.CustomerID,
        N'CreditLimit',
        CAST(d.CreditLimit AS NVARCHAR(50)),
        CAST(i.CreditLimit AS NVARCHAR(50)),
        N'UPDATE'
    FROM deleted d
    JOIN inserted i ON d.CustomerID = i.CustomerID
    WHERE ISNULL(d.CreditLimit, -1) <> ISNULL(i.CreditLimit, -1);
END;
GO
