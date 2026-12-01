
-- Datentypen
-- DATE        => Datum
-- DATETIME2   => Datum + Zeit

SELECT 
	*,
	DAY(Geburtsdatum) AS Tag, 
	MONTH(Geburtsdatum) AS Monat, 
	YEAR(Geburtsdatum) AS Jahr 
FROM Patienten

-- Convert und Format
SELECT 
	*,
	CONVERT(VARCHAR(10), Geburtsdatum, 104 ) AS GeburtsdatumDeutsch,
	FORMAT(Geburtsdatum, 'dd.MM.yyyy') AS GeburtsdatumDeutsch2 
FROM Patienten

SELECT 
	*,
	CONVERT(VARCHAR(19), TerminDatum, 120 ) AS TerminDatumDeutsch,
	FORMAT(TerminDatum, 'dd.MM.yyyy HH:mm:ss') AS TerminDatumDeutsch2 
FROM Termine

-- 
-- YEAR, MONTH, DAY, HOUR, MINUTE, SECOND
SELECT 
	*,
	DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum) AS Tage
FROM Aufenthalte


SELECT 
	*, 
	DATEDIFF(DAY, Geburtsdatum, GETDATE() ) AS TageAlt,
	DATEDIFF(YEAR, Geburtsdatum, GETDATE() ) AS "Alter",
	CASE
        WHEN DATEADD(
			YEAR,
             DATEDIFF(YEAR, Geburtsdatum, GETDATE()),
            Geburtsdatum
        ) > CAST(GETDATE() AS DATE)
        THEN 1
        ELSE 0
    END AS "Alter2",

	(
	DATEDIFF(YEAR, Geburtsdatum, GETDATE() )   
	- 
	CASE
        WHEN DATEADD(
			YEAR,
             DATEDIFF(YEAR, Geburtsdatum, GETDATE()),
            Geburtsdatum
        ) > CAST(GETDATE() AS DATE)
        THEN 1
        ELSE 0
    END)
	 AS "Alter3IstRichtig"


FROM Patienten


-- DateADD
SELECT *
FROM Termine
WHERE
 TerminDatum >= GETDATE() AND 
 TerminDatum < DATEADD(DAY, 7, GETDATE())
ORDER BY TerminDatum DESC


-- Standarfunktionen

SELECT GETDATE(), SYSDATETIME(), CURRENT_TIMESTAMP, SYSUTCDATETIME()


SET LANGUAGE 'German';
SET LANGUAGE 'English';
-- Hier aufpassen
SET DATEFIRST 1;   
SELECT 
	FORMAT(GETDATE(), 'dddd') AS Tagname,
	FORMAT(GETDATE(), 'MMMM') AS Monatsnamen ,
	FORMAT(GETDATE(), 'MMMM') AS Monatsnamen, 
	DATEPART(WEEKDAY, GETDATE()) AS Wochentag
Go

-- US
SET DATEFIRST 7;
-- DE
SET DATEFIRST 1; 
SELECT 
  DATEPART(WEEKDAY, '2026-11-30') AS Montag,
  DATEPART(WEEKDAY, '2026-12-01') AS Dienstag,
  DATEPART(WEEKDAY, '2026-12-02') AS Mittwoch,
  DATEPART(WEEKDAY, '2026-12-03') AS Donnerstag,
  DATEPART(WEEKDAY, '2026-12-04') AS Freitag,
  DATEPART(WEEKDAY, '2026-12-05') AS Samstag,
  DATEPART(WEEKDAY, '2026-12-06') AS Sonntag