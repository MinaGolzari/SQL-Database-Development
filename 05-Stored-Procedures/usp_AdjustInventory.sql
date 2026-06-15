/*
=========================================================
Procedure: dbo.usp_AdjustInventory

Purpose:
Adjust stock quantity safely.

Features:
- Transactions
- TRY/CATCH
- Row Locking
- Validation

EXEC dbo.usp_AdjustInventory
     @StockItemID=1,
     @AdjustmentQty=-10;
=========================================================
*/

CREATE OR ALTER PROCEDURE dbo.usp_AdjustInventory
(
    @StockItemID INT,
    @AdjustmentQty INT
)
AS
BEGIN

    SET NOCOUNT ON;

    BEGIN TRY

        BEGIN TRANSACTION;

        UPDATE Warehouse.StockItemHoldings
        SET QuantityOnHand =
            QuantityOnHand + @AdjustmentQty
        WHERE StockItemID = @StockItemID;

        IF EXISTS
        (
            SELECT 1
            FROM Warehouse.StockItemHoldings
            WHERE StockItemID=@StockItemID
            AND QuantityOnHand < 0
        )
        BEGIN
            RAISERROR(
                'Inventory cannot become negative',
                16,
                1
            );
        END

        COMMIT TRANSACTION;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH

END;
GO