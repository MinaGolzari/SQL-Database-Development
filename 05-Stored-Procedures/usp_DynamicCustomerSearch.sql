/*
=========================================================
Procedure: dbo.usp_DynamicCustomerSearch
Database : WideWorldImporters

Purpose:
Advanced customer search with optional filters.

Features:
- Dynamic Filtering
- Search
- Pagination
- Total Count

EXEC dbo.usp_DynamicCustomerSearch
     @CustomerName='Tail',
     @MinCreditLimit=1000,
     @PageNumber=1,
     @PageSize=10;
=========================================================
*/

CREATE OR ALTER PROCEDURE dbo.usp_DynamicCustomerSearch
(
    @CustomerName NVARCHAR(100) = NULL,
    @IsOnCreditHold BIT = NULL,
    @MinCreditLimit DECIMAL(18,2) = NULL,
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
        CreditLimit,
        IsOnCreditHold,
        PhoneNumber,
        COUNT(*) OVER() AS TotalRows
    FROM Sales.Customers
    WHERE
        (
            @CustomerName IS NULL
            OR CustomerName LIKE '%' + @CustomerName + '%'
        )
    AND (
            @IsOnCreditHold IS NULL
            OR IsOnCreditHold = @IsOnCreditHold
        )
    AND (
            @MinCreditLimit IS NULL
            OR CreditLimit >= @MinCreditLimit
        )
    ORDER BY CustomerName
    OFFSET @Offset ROWS
    FETCH NEXT @PageSize ROWS ONLY;

END;
GO