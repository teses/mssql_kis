USE KrankenhausDB;
GO

/* ============================================================
   CASE-Bedingungen in MS SQL Server: Lösungen

   Musterlösungen zu den sechs Aufgaben in dql_case_bedingungen_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.
   Die Reihenfolge der WHEN-Zweige ist bei Wertebereichen wichtig.
   ============================================================ */


/* Aufgabe 1: Aufenthaltsstatus als Text */

-- Einfaches CASE vergleicht den Status mit festen Werten.
SELECT
    AufenthaltID,
    PatientID,
    AufnahmeDatum,
    Status,
    CASE Status
        WHEN N'aktiv' THEN N'Laufender Aufenthalt'
        WHEN N'abgeschlossen' THEN N'Beendeter Aufenthalt'
        ELSE N'Unbekannter Status'
    END AS StatusText
FROM dbo.Aufenthalte
ORDER BY AufnahmeDatum ASC;


/* Aufgabe 2: Zimmerzuweisung erkennen */

-- IS NULL erkennt eine fehlende ZimmerID; = NULL wäre keine korrekte Prüfung.
SELECT
    PatientID,
    Vorname,
    Nachname,
    ZimmerID,
    CASE
        WHEN ZimmerID IS NULL THEN N'Kein Zimmer zugewiesen'
        ELSE N'Zimmer zugewiesen'
    END AS Zimmerzuweisung
FROM dbo.Patienten
ORDER BY Nachname ASC, Vorname ASC;


/* Aufgabe 3: Patienten nach Geburtsjahrgängen einteilen */

-- Beim zweiten WHEN sind Jahrgänge vor 1970 bereits vom ersten Zweig erfasst.
-- Deshalb genügt dort die obere Grenze 2000.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum,
    CASE
        WHEN YEAR(Geburtsdatum) < 1970 THEN N'Vor 1970'
        WHEN YEAR(Geburtsdatum) < 2000 THEN N'1970 bis 1999'
        ELSE N'Ab 2000'
    END AS Geburtsgruppe
FROM dbo.Patienten
ORDER BY Geburtsdatum ASC;


/* Aufgabe 4: Termine nach Tageszeit einteilen */

-- DATEPART liefert Stunden von 0 bis 23. 12 Uhr gehört zum Nachmittag,
-- 18 Uhr zum Abend; frühere Stunden werden jeweils vorher erfasst.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    CASE
        WHEN DATEPART(HOUR, TerminDatum) < 12 THEN N'Vormittag'
        WHEN DATEPART(HOUR, TerminDatum) < 18 THEN N'Nachmittag'
        ELSE N'Abend'
    END AS Tageszeit
FROM dbo.Termine
ORDER BY TerminDatum ASC;


/* Aufgabe 5: Aufenthaltsdauer einteilen */

-- Fehlende Entlassungsdaten zuerst behandeln, damit sie nicht als 'Lang' gelten.
-- Nach dem ersten Dauervergleich bleiben für 'Mittel' nur noch 7 bis 14 Tage.
SELECT
    AufenthaltID,
    PatientID,
    AufnahmeDatum,
    EntlassungsDatum,
    CASE
        WHEN EntlassungsDatum IS NULL THEN N'Noch offen'
        WHEN DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum) < 7 THEN N'Kurz'
        WHEN DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum) <= 14 THEN N'Mittel'
        ELSE N'Lang'
    END AS Aufenthaltsgruppe
FROM dbo.Aufenthalte
ORDER BY AufenthaltID ASC;


/* Aufgabe 6: Eigene Reihenfolge für Terminstatus */

-- CASE liefert den Sortierwert; TerminDatum und TerminID sortieren je Gruppe.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
ORDER BY
    CASE Status
        WHEN N'abgesagt' THEN 1
        WHEN N'geplant' THEN 2
        WHEN N'durchgeführt' THEN 3
        ELSE 4
    END ASC,
    TerminDatum ASC,
    TerminID ASC;
