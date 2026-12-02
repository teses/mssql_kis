USE KrankenhausDB;
GO

/* ============================================================
   Aggregationsfunktionen in MS SQL Server: Lösungen

   Musterlösungen zu den sieben Aufgaben in
   dql_aggregationen_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.
   Aufgaben mit einer Mindestanzahl können je nach Testdaten
   ein leeres Ergebnis liefern.
   ============================================================ */


/* Aufgabe 1: Aktive Aufenthalte zählen */

-- WHERE wählt zuerst die aktiven Aufenthalte aus; COUNT(*) zählt sie.
SELECT
    COUNT(*) AS AnzahlAktiveAufenthalte
FROM dbo.Aufenthalte
WHERE Status = N'aktiv';


/* Aufgabe 2: Termine und unterschiedliche Patienten zählen */

-- COUNT(*) zählt jeden Termin; DISTINCT zählt jede PatientID nur einmal.
SELECT
    COUNT(*) AS AnzahlTermine,
    COUNT(DISTINCT PatientID) AS AnzahlPatientenMitTermin
FROM dbo.Termine;


/* Aufgabe 3: Fehlende Qualifikationsangaben erkennen */

-- COUNT(Qualifikation) ignoriert NULL, zählt aber leere Zeichenfolgen mit.
-- Die Differenz zur Gesamtzahl ergibt die Anzahl der fehlenden Angaben.
SELECT
    COUNT(*) AS AnzahlPflegekraefte,
    COUNT(Qualifikation) AS MitQualifikation,
    COUNT(*) - COUNT(Qualifikation) AS OhneQualifikation
FROM dbo.Pflegepersonal;


/* Aufgabe 4: Zeitraum der gespeicherten Behandlungen */

-- MIN und MAX liefern den frühesten und spätesten Zeitpunkt inklusive Uhrzeit.
SELECT
    MIN(Datum) AS ErsteBehandlung,
    MAX(Datum) AS LetzteBehandlung
FROM dbo.Behandlungen;


/* Aufgabe 5: Dauer abgeschlossener Aufenthalte auswerten */

-- Nur abgeschlossene Aufenthalte mit Entlassungsdatum berücksichtigen.
-- DATEDIFF liefert die Tagesdifferenz; ein Aufenthalt am selben Tag zählt 0 Tage.
-- CAST vor AVG verhindert, dass der Durchschnitt als ganze Zahl berechnet wird.
SELECT
    SUM(DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum))
        AS SummeAufenthaltstage,
    AVG(CAST(
        DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum)
        AS DECIMAL(10, 2)
    )) AS DurchschnittlicheAufenthaltstage,
    MIN(DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum))
        AS KuerzesterAufenthalt,
    MAX(DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum))
        AS LaengsterAufenthalt
FROM dbo.Aufenthalte
WHERE Status = N'abgeschlossen'
  AND EntlassungsDatum IS NOT NULL;


/* Aufgabe 6: Patientenzahl je Versicherung */

-- GROUP BY bildet eine Gruppe je vorhandener VersicherungID.
-- Bei gleicher Patientenzahl sorgt die VersicherungID für eine feste Reihenfolge.
SELECT
    VersicherungID,
    COUNT(*) AS AnzahlPatienten
FROM dbo.Patienten
GROUP BY VersicherungID
ORDER BY AnzahlPatienten DESC, VersicherungID ASC;


/* Aufgabe 7: Ärzte mit mindestens fünf geplanten Terminen */

-- WHERE beschränkt die Zeilen vor dem Gruppieren auf geplante Termine.
-- HAVING behält anschließend nur Arztgruppen mit mindestens fünf Terminen.
SELECT
    ArztID,
    COUNT(*) AS AnzahlGeplanteTermine
FROM dbo.Termine
WHERE Status = N'geplant'
GROUP BY ArztID
HAVING COUNT(*) >= 5
ORDER BY AnzahlGeplanteTermine DESC, ArztID ASC;
