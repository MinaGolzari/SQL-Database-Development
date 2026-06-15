-- Audit table (Auditing module)
-- Same audit store as 08 — use one deployment path in production
-- Database: WideWorldImporters


IF OBJECT_ID(N'dbo.CustomerAudit', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.CustomerAudit
    (
        AuditID INT IDENTITY(1, 1) NOT NULL PRIMARY KEY,
        CustomerID INT NOT NULL,
        ColumnName NVARCHAR(128) NOT NULL,
        OldValue NVARCHAR(MAX) NULL,
        NewValue NVARCHAR(MAX) NULL,
        ActionType NVARCHAR(10) NOT NULL DEFAULT N'UPDATE',
        ChangedBy NVARCHAR(256) NOT NULL DEFAULT SUSER_SNAME(),
        ChangedAt DATETIME2(0) NOT NULL DEFAULT SYSUTCDATETIME()
    );

    CREATE INDEX IX_CustomerAudit_CustomerID
        ON dbo.CustomerAudit (CustomerID, ChangedAt DESC);
END;
GO
