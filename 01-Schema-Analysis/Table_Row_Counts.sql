-- Table Row Counts
-- Returns the total number of rows for each table in the database
-- Database: WideWorldImporters


SELECT
    s.name AS SchemaName,     
    t.name AS TableName,             
    SUM(p.rows) AS TotalRows        
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id     
INNER JOIN sys.partitions p
    ON t.object_id = p.object_id    
WHERE p.index_id IN (0,1)           -- 0 = heap (table without clustered index)
                                    -- 1 = clustered index (most common)
                                    -- Excludes non-clustered indexes to avoid duplicates
GROUP BY s.name, t.name              
ORDER BY TotalRows DESC;            
