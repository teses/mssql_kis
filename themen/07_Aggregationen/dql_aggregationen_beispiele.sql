USE KrankenhausDB;
GO

/* ============================================================
   Aggregationsfunktionen in MS SQL Server: Beispiele

   Zehn Beispiele zum gemeinsamen Ausprobieren.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.

   COUNT zählt, SUM summiert, AVG berechnet den Durchschnitt.
   MIN liefert den kleinsten, MAX den größten Wert.
   Ohne GROUP BY entsteht bei diesen Abfragen eine Ergebniszeile;
   mit GROUP BY entsteht eine Ergebniszeile je vorhandener Gruppe.
   ============================================================ */


-- Beispiel 1: Patienten zählen und Zimmerzuweisungen vergleichen.
-- COUNT(*) zählt alle Zeilen; COUNT(ZimmerID) ignoriert NULL.
SELECT
    COUNT(*) AS AnzahlPatienten,
    COUNT(ZimmerID) AS PatientenMitZimmer,
	COUNT(*) - COUNT(ZimmerID) AS PatientenOhneZimmer 
FROM dbo.Patienten;

-- Beispiel 2: Unterschiedliche behandelte Patienten zählen.
-- DISTINCT sorgt dafür, dass jeder Patient nur einmal gezählt wird,
-- auch wenn für ihn mehrere Behandlungen gespeichert sind.
SELECT
    COUNT(DISTINCT PatientID) AS AnzahlBehandeltePatienten
FROM dbo.Behandlungen;


-- Beispiel 3: Frühestes und spätestes Geburtsdatum ermitteln.
-- Das früheste Geburtsdatum gehört zum ältesten Patienten.
-- Die Abfrage liefert Datumswerte, keine Namen der Patienten.
SELECT
    MIN(Geburtsdatum) AS GeburtsdatumAeltesterPatient,
    MAX(Geburtsdatum) AS GeburtsdatumJuengsterPatient
FROM dbo.Patienten;


-- Beispiel 4: Gesamtdauer und durchschnittliche Aufenthaltsdauer.
-- WHERE berücksichtigt nur abgeschlossene Aufenthalte mit Entlassungsdatum.
-- DATEDIFF zählt die Tagesdifferenz: vom 10. bis 12. sind es 2 Tage;
-- Aufnahme und Entlassung am selben Tag ergeben 0 Tage.
-- CAST vor AVG ermöglicht einen Durchschnitt mit Nachkommastellen.
SELECT
    SUM(DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum))
        AS SummeAufenthaltstage,
    AVG(CAST(
        DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum)
        AS DECIMAL(10, 2)
    )) AS DurchschnittlicheAufenthaltstage
FROM dbo.Aufenthalte
WHERE Status = N'abgeschlossen'
  AND EntlassungsDatum IS NOT NULL;


-- Beispiel 5: Anzahl der Termine je Status ermitteln.
-- GROUP BY fasst alle Zeilen mit demselben Status zusammen.
-- Status steht als nicht aggregierte SELECT-Spalte auch im GROUP BY.
SELECT
    Status,
    COUNT(*) AS AnzahlTermine
FROM dbo.Termine
GROUP BY Status
ORDER BY AnzahlTermine DESC, Status ASC;


-- Beispiel 6: Stationen mit mindestens fünf Aufenthalten anzeigen.
-- WHERE würde einzelne Zeilen vor dem Gruppieren filtern.
-- HAVING filtert hier die Gruppen nach dem Zählen.
SELECT
    StationID,
    COUNT(*) AS AnzahlAufenthalte
FROM dbo.Aufenthalte
GROUP BY StationID
HAVING COUNT(*) >= 5
ORDER BY AnzahlAufenthalte DESC, StationID ASC;


-- Beispiel 7: GROUP BY mit einer Spalte - Termine je Arzt zählen.
-- Alle Termine mit derselben ArztID bilden eine Gruppe.
-- Jeder Arzt mit mindestens einem Termin erhält eine Ergebniszeile.
SELECT
    ArztID,
    COUNT(*) AS AnzahlTermine
FROM dbo.Termine
GROUP BY ArztID
ORDER BY AnzahlTermine DESC, ArztID ASC;


-- Beispiel 8: GROUP BY mit mehreren Spalten - Termine je Arzt und Status.
-- Jede Kombination aus ArztID und Status bildet eine eigene Gruppe.
-- Ein Arzt kann deshalb mehrere Ergebniszeilen erhalten, zum Beispiel
-- eine für 'geplant' und eine für 'durchgeführt'.
-- Beide nicht aggregierten SELECT-Spalten stehen auch im GROUP BY.
SELECT
    ArztID,
    Status,
    COUNT(*) AS AnzahlTermine
FROM dbo.Termine
GROUP BY ArztID, Status
ORDER BY ArztID ASC, Status ASC;


-- Beispiel 9: HAVING ergänzen - Ärzte mit mindestens fünf Terminen.
-- Wie Beispiel 7, aber nach dem Gruppieren bleiben nur Gruppen übrig,
-- deren Anzahl mindestens fünf beträgt. Alle Terminstatuswerte zählen mit.
-- Im HAVING wird COUNT(*) wiederholt; der SELECT-Alias gilt dort nicht.
SELECT
    ArztID,
    COUNT(*) AS AnzahlTermine
FROM dbo.Termine
GROUP BY ArztID
HAVING COUNT(*) >= 5
ORDER BY AnzahlTermine DESC, ArztID ASC;


-- Beispiel 10: WHERE und HAVING kombinieren - mindestens fünf geplante Termine.
-- 1. WHERE wählt zuerst nur die einzelnen geplanten Termine aus.
-- 2. GROUP BY gruppiert diese Termine nach ArztID.
-- 3. HAVING behält nur Arztgruppen mit mindestens fünf geplanten Terminen.
-- Im Vergleich zu Beispiel 9 zählen durchgeführte und abgesagte Termine
-- dadurch nicht mehr zur Mindestanzahl.
SELECT
    ArztID,
    COUNT(*) AS AnzahlGeplanteTermine
FROM dbo.Termine
WHERE Status = N'geplant'
GROUP BY ArztID
HAVING COUNT(*) >= 5
ORDER BY AnzahlGeplanteTermine DESC, ArztID ASC;


/* Merke:
   GROUP BY bestimmt, welche Zeilen gemeinsam ausgewertet werden.
   WHERE filtert einzelne Zeilen vor dem Gruppieren.
   HAVING filtert die gebildeten Gruppen anhand der Aggregation.
   Außer COUNT(*) ignorieren die hier verwendeten Aggregationsfunktionen NULL.
   Ohne passende Zeilen liefert COUNT den Wert 0; SUM, AVG, MIN und MAX
   liefern NULL. Eine gruppierte Abfrage ohne passende Zeilen bleibt leer.
*/
