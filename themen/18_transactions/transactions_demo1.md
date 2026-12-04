
# Transaktion Demo

Demo mit Bankkonten

Vorbereitung einer Beispieltabelle
Diese Tabelle kannst du für sämtliche nachfolgenden Demonstrationen verwenden.

```SQL
CREATE TABLE dbo.Konten (
    KontoID INT PRIMARY KEY,
    Inhaber VARCHAR(100) NOT NULL,
    Kontostand DECIMAL(12,2) NOT NULL,
    CONSTRAINT CK_Kontostand CHECK (Kontostand >= 0)
);

INSERT INTO dbo.Konten
VALUES
    (1, 'Peter Müller', 1000),
    (2, 'Anna Meier', 500),
    (3, 'Max Schmidt', 2500);

SELECT * FROM dbo.Konten;
```

## Demonstration: COMMIT

Eine erfolgreiche Überweisung durchführen.

```SQL
BEGIN TRANSACTION;

UPDATE dbo.Konten
SET Kontostand = Kontostand - 200
WHERE KontoID = 1;

UPDATE dbo.Konten
SET Kontostand = Kontostand + 200
WHERE KontoID = 2;

COMMIT TRANSACTION;

SELECT * FROM dbo.Konten;
```

Die Änderungen werden dauerhaft bestätigt.

## Demonstration: ROLLBACK

```SQL
BEGIN TRANSACTION;

UPDATE dbo.Konten
SET Kontostand = 0;

SELECT * FROM dbo.Konten;
```

Alle Kontostände stehen jetzt innerhalb der eigenen Sitzung auf 0.

```SQL
ROLLBACK TRANSACTION;

SELECT * FROM dbo.Konten;
```

Die ursprünglichen Kontostände sind wieder vorhanden.

Wichtig: Ein ROLLBACK ist nach einem erfolgreichen COMMIT nicht mehr möglich.

## Während der Transaktion

Während der Transaktion bleibt die Tabelle gesperrt. Andere Sessions können nicht die Tabelle lesen.
