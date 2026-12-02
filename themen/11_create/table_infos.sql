

--  Tabelleninformationen anzeigen:
EXEC sp_help 'dbo.Patienten';


Spalten und Datentypen anzeigen:
SELECT *
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Mitarbeiter'
AND TABLE_SCHEMA = 'dbo';


Constraints anzeigen:
SELECT *
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_NAME = 'Mitarbeiter'
AND TABLE_SCHEMA = 'dbo';


Alle Tabellen der Datenbank anzeigen:
SELECT *
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';