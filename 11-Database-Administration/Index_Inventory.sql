-- Index inventory: name, type, key columns, size (WideWorldImporters)
-- Requires SQL Server 2017+ for STRING_AGG

SELECT
    OBJECT_SCHEMA_NAME(i.object_id) AS SchemaName,
    OBJECT_NAME(i.object_id) AS TableName,
    i.name AS IndexName,
    i.type_desc,
    ps.row_count,
    CAST(ps.used_page_count * 8.0 / 1024 AS DECIMAL(18,2)) AS SizeMB
FROM sys.indexes i
JOIN sys.dm_db_partition_stats ps
    ON i.object_id = ps.object_id
   AND i.index_id = ps.index_id
WHERE i.object_id > 100
ORDER BY SizeMB DESC;
