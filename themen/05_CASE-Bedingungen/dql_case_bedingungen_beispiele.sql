USE KrankenhausDB;
GO

/* ============================================================
   CASE-Bedingungen in MS SQL Server

   Tabellen: Patienten, Aufenthalte und Termine
   Beispiele zum gemeinsamen Ausprobieren.
   Teilnehmeraufgaben stehen in dql_case_bedingungen_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.

   CASE liefert einen Wert. Der erste passende WHEN-Zweig gilt.
   ELSE ist der Standardwert; ohne ELSE entsteht bei keinem Treffer NULL.
   NULL wird mit IS NULL geprüft.
   ============================================================ */


/* ============================================================
   Beispiele
   ============================================================ */

-- Beispiel 1: Einfaches CASE für die Statuswerte von Terminen.
-- Ein Spaltenwert wird mit mehreren festen Werten verglichen.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status,
    CASE Status
        WHEN N'geplant' THEN N'Termin geplant'
        WHEN N'durchgeführt' THEN N'Termin erledigt'
        WHEN N'abgesagt' THEN N'Termin abgesagt'
        ELSE N'Status unbekannt'
    END AS StatusText
FROM dbo.Termine
ORDER BY TerminDatum;


-- Beispiel 2: Gesuchtes CASE für Gruppen von Geburtsjahrgängen.
-- Die Bedingungen werden der Reihe nach geprüft; der erste Treffer gilt.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum,
    CASE
        WHEN YEAR(Geburtsdatum) < 1980 THEN N'Vor 1980'
        WHEN YEAR(Geburtsdatum) < 2000 THEN N'1980 bis 1999'
        ELSE N'Ab 2000'
    END AS Geburtsgruppe
FROM dbo.Patienten
ORDER BY Geburtsdatum;

-- mit SELECt drumherum um die Counts zu ermitteln
SELECT Geburtsgruppe, COUNT(*) as Menge FROM (

	SELECT
		PatientID,
		Vorname,
		Nachname,
		Geburtsdatum,
		CASE
			WHEN YEAR(Geburtsdatum) < 1980 THEN N'Vor 1980'
			WHEN YEAR(Geburtsdatum) < 2000 THEN N'1980 bis 1999'
			ELSE N'Ab 2000'
		END AS Geburtsgruppe
	FROM dbo.Patienten 

) AS a
GROUP BY Geburtsgruppe


-- Beispiel 3: Fehlendes Entlassungsdatum mit IS NULL erkennen.
-- CASE ergänzt nur die Ausgabe; es trägt kein Entlassungsdatum ein.
SELECT
    AufenthaltID,
    PatientID,
    AufnahmeDatum,
    EntlassungsDatum,
    CASE
        WHEN EntlassungsDatum IS NULL THEN N'Noch im Krankenhaus'
        ELSE N'Bereits entlassen'
    END AS Entlassungsinfo
FROM dbo.Aufenthalte
ORDER BY AufnahmeDatum;


-- Beispiel 4: CASE in ORDER BY für eine eigene Sortierreihenfolge.
-- Die Zahlen bestimmen die Gruppenfolge; innerhalb der Gruppe gilt das Datum.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
ORDER BY
    CASE Status
        WHEN N'geplant' THEN 1
        WHEN N'durchgeführt' THEN 2
        WHEN N'abgesagt' THEN 3
        ELSE 4
    END,
    TerminDatum,
    TerminID;
