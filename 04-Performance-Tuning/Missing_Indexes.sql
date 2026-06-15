-- Missing index suggestions from DMVs (review before creating)
-- Database: WideWorldImporters

SELECT
    OBJECT_SCHEMA_NAME(mid.object_id) AS SchemaName,
    OBJECT_NAME(mid.object_id) AS TableName,
    migs.user_seeks + migs.user_scans AS TotalUses,
    migs.avg_user_impact AS ImpactPercent,
    CAST(
        migs.avg_total_user_cost * migs.avg_user_impact * (migs.user_seeks + migs.user_scans)
        AS DECIMAL(18, 2)
    ) AS ImprovementScore,
    mid.equality_columns AS EqualityColumns,
    mid.inequality_columns AS InequalityColumns,
    mid.included_columns AS IncludedColumns
FROM sys.dm_db_missing_index_groups mig
JOIN sys.dm_db_missing_index_group_stats migs
    ON mig.index_group_handle = migs.group_handle
JOIN sys.dm_db_missing_index_details mid
    ON mig.index_handle = mid.index_handle
WHERE mid.database_id = DB_ID()
ORDER BY ImprovementScore DESC;
