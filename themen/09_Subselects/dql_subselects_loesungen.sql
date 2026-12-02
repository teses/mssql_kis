USE KrankenhausDB;
GO

/* ============================================================
   Subselects in MS SQL Server: Lösungen

   Musterlösungen zu den neun Aufgaben in dql_subselects_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.
   Abfragen nach fehlenden Zuordnungen oder mit Mindestanzahlen
   können je nach Testdaten leer bleiben.

   Gliederung nach den drei Arten:
   1. Single Row Subselect: Ein einzelner Vergleichswert (Aufgabe 1).
   2. Multiple Row Subselect: Eine Wertemenge mit IN, ANY, ALL
      und ergänzend NOT IN (Aufgaben 2 bis 5).
   3. Correlated Subselect: Bezug auf die äußere Abfrage (Aufgaben 6 bis 8).
   Ergänzung: Ein Subselect als Tabelle in FROM (Aufgabe 9).
   ============================================================ */


/* ============================================================
   1. Single Row Subselect - ein einzelner Vergleichswert
   ============================================================ */


/* Aufgabe 1: Die jüngsten Patienten */

-- MAX liefert das späteste Geburtsdatum; der Vergleich berücksichtigt alle Gleichstände.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    p.Geburtsdatum
FROM dbo.Patienten AS p
WHERE p.Geburtsdatum = (
    SELECT MAX(Geburtsdatum)
    FROM dbo.Patienten
)
ORDER BY p.PatientID ASC;


/* ============================================================
   2. Multiple Row Subselect - eine Menge von Vergleichswerten
   ============================================================ */


/* Aufgabe 2: Ärzte mit geplanten Terminen */

-- IN prüft die Zugehörigkeit zur Menge der ArztIDs mit geplanten Terminen.
-- Mehrere passende Termine erzeugen keine zusätzlichen Arztzeilen.
SELECT
    a.ArztID,
    a.Vorname,
    a.Nachname
FROM dbo.Aerzte AS a
WHERE a.ArztID IN (
    SELECT t.ArztID
    FROM dbo.Termine AS t
    WHERE t.Status = N'geplant'
)
ORDER BY a.Nachname ASC, a.Vorname ASC, a.ArztID ASC;

 

/* Aufgabe 5: Zimmer ohne zugeordnete Patienten */

-- NULL aus der Vergleichsmenge entfernen, da Patienten ohne Zimmer gespeichert sein können.
SELECT
    z.ZimmerID,
    z.ZimmerNr,
    z.Zimmertyp
FROM dbo.Zimmer AS z
WHERE z.ZimmerID NOT IN (
    SELECT p.ZimmerID
    FROM dbo.Patienten AS p
    WHERE p.ZimmerID IS NOT NULL
)
ORDER BY z.ZimmerNr ASC, z.ZimmerID ASC;


/* ============================================================
   3. Correlated Subselect - Bezug auf die äußere Abfrage
   ============================================================ */


/* Aufgabe 6: Medikamente mit mindestens einer Verordnung */

-- Der innere Alias mv wird über MedikamentID mit dem äußeren Alias m korreliert.
-- EXISTS benötigt lediglich eine passende Verordnung.
SELECT
    m.MedikamentID,
    m.Name
FROM dbo.Medikamente AS m
WHERE EXISTS (
    SELECT 1
    FROM dbo.Medikamentenverordnungen AS mv
    WHERE mv.MedikamentID = m.MedikamentID
)
ORDER BY m.Name ASC, m.MedikamentID ASC;


/* Aufgabe 7: Patienten ohne gespeicherte Behandlung */

-- NOT EXISTS lässt nur Patienten ohne passende Behandlungszeile durch.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname
FROM dbo.Patienten AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Behandlungen AS b
    WHERE b.PatientID = p.PatientID
)
ORDER BY p.PatientID ASC;


/* Aufgabe 8: Behandlungszahlen je Arzt */

-- Der skalare Subselect zählt die Behandlungen des jeweiligen äußeren Arztes.
-- COUNT(*) ergibt bei fehlenden Behandlungen 0; alle Ärzte bleiben erhalten.
SELECT
    a.ArztID,
    a.Vorname,
    a.Nachname,
    (
        SELECT COUNT(*)
        FROM dbo.Behandlungen AS b
        WHERE b.ArztID = a.ArztID
    ) AS AnzahlBehandlungen
FROM dbo.Aerzte AS a
ORDER BY AnzahlBehandlungen DESC, a.ArztID ASC;


/* ============================================================
   Ergänzung: Ein Subselect als Tabelle in FROM
   ============================================================ */


/* Aufgabe 9: Patienten mit mindestens drei geplanten Terminen */

-- Innen zuerst geplante Termine auswählen und je PatientID zählen.
-- Außen die abgeleitete Ergebnistabelle terminzahlen anhand der Anzahl filtern.
SELECT
    terminzahlen.PatientID,
    terminzahlen.AnzahlGeplanteTermine
FROM (
    SELECT
        t.PatientID,
        COUNT(*) AS AnzahlGeplanteTermine
    FROM dbo.Termine AS t
    WHERE t.Status = N'geplant'
    GROUP BY t.PatientID
) AS terminzahlen
WHERE terminzahlen.AnzahlGeplanteTermine >= 3
ORDER BY terminzahlen.AnzahlGeplanteTermine DESC, terminzahlen.PatientID ASC;
