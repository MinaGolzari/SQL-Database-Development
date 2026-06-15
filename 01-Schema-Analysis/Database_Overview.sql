-- Database Overview
-- High-level snapshot of the current database (identity, files, schema layout)
-- Database: WideWorldImporters


-- 1) Database identity and configuration
SELECT
    DB_NAME() AS DatabaseName,
    d.compatibility_level AS CompatibilityLevel,
    d.recovery_model_desc AS RecoveryModel,
    d.collation_name AS Collation,
    d.create_date AS CreateDate
FROM sys.databases d
WHERE d.name = DB_NAME();

-- 2) Data and log file sizes (MB)
SELECT
    name AS FileName,
    type_desc AS FileType,
    physical_name AS PhysicalPath,
    CAST(size * 8.0 / 1024 AS DECIMAL(18, 2)) AS SizeMB
FROM sys.database_files
ORDER BY type_desc, file_id;

-- 3) User table count per schema
SELECT
    s.name AS SchemaName,
    COUNT(t.object_id) AS TableCount
FROM sys.schemas s
LEFT JOIN sys.tables t
    ON t.schema_id = s.schema_id
   AND t.is_ms_shipped = 0
GROUP BY s.name
HAVING COUNT(t.object_id) > 0
ORDER BY TableCount DESC, SchemaName;
