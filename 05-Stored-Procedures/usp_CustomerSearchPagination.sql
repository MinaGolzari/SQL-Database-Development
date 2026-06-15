/*
=========================================================
Procedure: dbo.usp_CustomerSearchPagination
Database : WideWorldImporters

Purpose:
Search customers by name with server-side
pagination support.

Features:
- Search Filtering
- OFFSET/FETCH Pagination
- Total Row Count
- Window Functions

Parameters:
    @SearchTerm - Customer name filter
    @PageNumber - Page number
    @PageSize   - Rows per page

Example:
EXEC dbo.usp_CustomerSearchPagination
     @SearchTerm = 'Tailspin',
     @PageNumber = 1,
     @PageSize   = 20;
=========================================================
*/
CREATE OR ALTER PROCEDURE dbo.usp_CustomerSearchPagination
(
    @SearchTerm NVARCHAR(100) = NULL,
    @PageNumber INT = 1,
    @PageSize INT = 20
)
AS
BEGIN

    SET NOCOUNT ON;

    DECLARE @Offset INT =
        (@PageNumber - 1) * @PageSize;

    SELECT
        CustomerID,
        CustomerName,
        PhoneNumber,
        CreditLimit,
        IsOnCreditHold,
        COUNT(*) OVER() AS TotalRows
    FROM Sales.Customers
    WHERE
        @SearchTerm IS NULL
        OR CustomerName LIKE '%' + @SearchTerm + '%'
    ORDER BY CustomerName
    OFFSET @Offset ROWS
    FETCH NEXT @PageSize ROWS ONLY;

END