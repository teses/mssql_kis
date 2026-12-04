

CREATE OR ALTER PROCEDURE usp_Alterspruefung
    @Alter INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @Alter >= 18 
    BEGIN
        SELECT 'Volljährig';
    END;
    ELSE
    BEGIN
        SELECT 'Minderjährig';
    END;

END;
GO

EXEC usp_Alterspruefung @Alter = 20