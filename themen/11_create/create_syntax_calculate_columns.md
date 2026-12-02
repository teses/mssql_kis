

# Berechnete Spalten (Computed Columns)

MSSQL ermöglicht Spalten, deren Werte automatisch aus anderen Spalten berechnet werden.

```SQL
CREATE TABLE dbo.Rechnungspositionen (
    PositionID INT IDENTITY(1,1) PRIMARY KEY,
    Bezeichnung NVARCHAR(100) NOT NULL,
    Menge INT NOT NULL,
    Einzelpreis DECIMAL(10,2) NOT NULL,

    Gesamtpreis AS (Menge * Einzelpreis)
);


INSERT INTO dbo.Rechnungspositionen
    (Bezeichnung, Menge, Einzelpreis)
VALUES
    (N'Monitor', 3, 199.99),
    (N'Tastatur', 5, 29.99);

SELECT * FROM dbo.Rechnungspositionen;
```

Mit PERSISTED kann der Wert bei geeigneten Ausdrücken physisch gespeichert werden.

```SQL
Gesamtpreis AS (Menge * Einzelpreis) PERSISTED
```

