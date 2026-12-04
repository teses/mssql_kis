# Regex DEMO

- SQL Server 2025 (17.x)
- Kompatibilitätslevel 170
-  -PCR legacy

```SQL
SELECT @@VERSION;

SELECT name, compatibility_level
FROM sys.databases;
```

## Demodaten

```SQL
CREATE TABLE RegexDemo (
    ID INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100),
    PLZ VARCHAR(20),
    Email VARCHAR(100),
    Telefon VARCHAR(50),
    ICDCode VARCHAR(20)
);

INSERT INTO RegexDemo
    (Name, PLZ, Email, Telefon, ICDCode)
VALUES
    ('Peter Müller', '46535', 'peter@beispiel.de', '02064-123456', 'E11.9'),
    ('Anna Meier',   '47051', 'anna@beispiel.de',  '+49 203 12345', 'J45.0'),
    ('Max Schmidt',  '1234',  'max.beispiel.de',   'ABC123', 'A09'),
    ('Lisa Weber',   '46A35', 'lisa@',            '0172/1234567', '123'),
    ('Paul Fischer', '01234', 'paul@test.de',     '0172 9876543', 'I10'),
    ('Klaus Becker', '123456','klaus',            'Keine Nummer', 'XYZ');

```


```SQL
SELECT *
FROM RegexDemo
WHERE REGEXP_LIKE(PLZ, '^[0-9]{5}$');


-- Fehlerhafte Postleitzahlen finden:
SELECT *
FROM RegexDemo
WHERE NOT REGEXP_LIKE(PLZ, '^\d{5}$');


-- Email
SELECT *
FROM RegexDemo
WHERE REGEXP_LIKE(
    Email,
    '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
);

-- ICD-Codes überprüfen
SELECT *
FROM RegexDemo
WHERE REGEXP_LIKE(
    ICDCode,
    '^[A-Z][0-9]{2}(\.[0-9]{1,2})?$'
);
```


kombination mit case

```SQL
SELECT
    Name,
    PLZ,
    CASE
        WHEN REGEXP_LIKE(PLZ, '^\d{5}$')
            THEN 'Gueltig'
        ELSE 'Ungueltig'
    END AS Pruefung
FROM RegexDemo;

```

## REGEXP_REPLACE() – Telefonnummern bereinigen

```SQL
SELECT
    Telefon,
    REGEXP_REPLACE(Telefon, '[^0-9]', '')
        AS Bereinigt
FROM RegexDemo;
```