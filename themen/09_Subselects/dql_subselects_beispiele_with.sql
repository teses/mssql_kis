/*
Das Schlüsselwort WITH leitet in Microsoft SQL Server 
eine sogenannte Common Table Expression (CTE) ein.

Eine CTE ist eine benannte, temporäre Ergebnismenge, 
die innerhalb einer SQL-Anweisung wie eine Tabelle abgefragt werden kann.

Man kann sich eine CTE vereinfacht als eine temporäre, virtuelle Tabelle vorstellen. 
Sie wird allerdings nicht automatisch physisch gespeichert.
*/

WITH Auswahl AS (
  SELECT DATEDIFF(day, AufnahmeDatum,
    EntlassungsDatum) AS Tage
  FROM dbo.Aufenthalte
  WHERE AufenthaltID IN (1,2,13,14851)
)
SELECT 
    COUNT(*) AS Zeilen,
    COUNT(Tage) AS Abgeschlossen,
    SUM(Tage) AS Summe
FROM Auswahl;

-- Abfrage ohne WITH
-- Die gleiche Abfrage könnte man auch mit einer Unterabfrage (Derived Table) schreiben:
SELECT
    COUNT(*) AS Zeilen,
    COUNT(Tage) AS Abgeschlossen,
    SUM(Tage) AS Summe
FROM (
    SELECT DATEDIFF(day, AufnahmeDatum,
        EntlassungsDatum) AS Tage
    FROM dbo.Aufenthalte
    WHERE AufenthaltID IN (1, 2, 13, 14851)
) AS Auswahl;


-- Wichtige Besonderheiten in MS SQL
-- Gültigkeitsbereich
-- Eine CTE gilt ausschließlich für die unmittelbar nachfolgende SQL-Anweisung.
WITH Auswahl AS (
    SELECT * FROM dbo.Aufenthalte
)
SELECT * FROM Auswahl; -- Funktioniert

SELECT * FROM Auswahl; -- Fehler