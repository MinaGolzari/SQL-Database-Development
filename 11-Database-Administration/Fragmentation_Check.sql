-- Index Fragmentation Check (Admin)
-- Finds indexes with high fragmentation that may need REBUILD or REORGANIZE
-- Database: WideWorldImporters


SELECT
    OBJECT_SCHEMA_NAME(ips.object_id) AS SchemaName,
    OBJECT_NAME(ips.object_id) AS TableName,
    i.name AS IndexName,
    ips.index_type_desc AS IndexType,
    ips.alloc_unit_type_desc AS AllocUnitType,
    ips.avg_fragmentation_in_percent AS FragmentationPercent,
    ips.fragment_count AS FragmentCount,
    ips.page_count AS PageCount,
    CASE
        WHEN ips.avg_fragmentation_in_percent > 30 THEN N'REBUILD'
        WHEN ips.avg_fragmentation_in_percent > 10 THEN N'REORGANIZE'
        ELSE N'OK'
    END AS SuggestedAction
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, N'LIMITED') ips
INNER JOIN sys.indexes i
    ON i.object_id = ips.object_id
   AND i.index_id = ips.index_id
WHERE ips.index_id > 0
  AND ips.page_count >= 1000
  AND ips.avg_fragmentation_in_percent > 10
ORDER BY ips.avg_fragmentation_in_percent DESC, ips.page_count DESC;
