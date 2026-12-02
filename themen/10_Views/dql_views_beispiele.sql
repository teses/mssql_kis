USE KrankenhausDB;
GO

/* ============================================================
   Views in MS SQL Server: Beispiele

   Acht Beispiele zum gemeinsamen Ausprobieren.
   Teilnehmeraufgaben stehen in dql_views_aufgaben.sql.
   Die Beispiele verwenden View-Namen mit dem Präfix vw_Beispiel_.

   Eine normale View ist eine unter einem Namen gespeicherte SELECT-Abfrage.
   Sie speichert die Abfragedefinition und liefert beim Abfragen die Daten
   der zugrunde liegenden Tabellen, ohne eine eigene Datenkopie anzulegen.

   CREATE VIEW legt eine View an; ALTER VIEW ändert ihre Definition.
   CREATE OR ALTER VIEW erstellt sie neu oder ändert eine vorhandene View.
   Eine View-Definition muss am Anfang eines eigenen Batches stehen.
   GO trennt diese Batches beispielsweise in SQL Server Management Studio.
   ORDER BY steht beim Abfragen der View und bestimmt dort die Reihenfolge.
   ============================================================ */


-- Beispiel 1: Eine einfache Patienten-View anlegen und abfragen.
-- Die View bietet eine feste Auswahl an Spalten aus Patienten.
-- CREATE OR ALTER ermöglicht auch ein erneutes Ausführen des Beispiels.
CREATE OR ALTER VIEW dbo.vw_Beispiel_Patienten
AS
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.Patienten;
GO

-- Nach GO wird die View wie eine Tabelle in FROM verwendet.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.vw_Beispiel_Patienten
ORDER BY Nachname ASC, Vorname ASC, PatientID ASC;
GO


-- Beispiel 2: Die vorhandene View beim Abfragen zusätzlich filtern.
-- WHERE schränkt diese Ausgabe ein; die View-Definition bleibt bestehen.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.vw_Beispiel_Patienten
WHERE Geburtsdatum < '19800101'
ORDER BY Geburtsdatum ASC, PatientID ASC;
GO


-- Beispiel 3: Eine View mit einem fest eingebauten Filter.
-- Jede Abfrage dieser View berücksichtigt nur Aufenthalte mit Status 'aktiv'.
CREATE OR ALTER VIEW dbo.vw_Beispiel_AktiveAufenthalte
AS
SELECT
    AufenthaltID,
    PatientID,
    StationID,
    AufnahmeDatum,
    Status
FROM dbo.Aufenthalte
WHERE Status = N'aktiv';
GO

SELECT
    AufenthaltID,
    PatientID,
    StationID,
    AufnahmeDatum,
    Status
FROM dbo.vw_Beispiel_AktiveAufenthalte
ORDER BY AufnahmeDatum ASC, AufenthaltID ASC;
GO


-- Beispiel 4: Mehrere Tabellen in einer View verbinden.
-- Die JOINs ergänzen Termine um die Patienten- und Arztnamen.
-- Spaltenaliase geben den Vor- und Nachnamen eindeutige Namen in der View.
CREATE OR ALTER VIEW dbo.vw_Beispiel_TerminDetails
AS
SELECT
    t.TerminID,
    t.TerminDatum,
    t.Status,
    p.PatientID,
    p.Vorname AS PatientVorname,
    p.Nachname AS PatientNachname,
    a.ArztID,
    a.Vorname AS ArztVorname,
    a.Nachname AS ArztNachname
FROM dbo.Termine AS t
INNER JOIN dbo.Patienten AS p    ON t.PatientID = p.PatientID
INNER JOIN dbo.Aerzte AS a ON t.ArztID = a.ArztID;
GO

-- Der Aufrufer benötigt für diese Übersicht nur noch die View.
SELECT
    TerminID,
    TerminDatum,
    PatientVorname,
    PatientNachname,
    ArztVorname,
    ArztNachname
FROM dbo.vw_Beispiel_TerminDetails
WHERE Status = N'geplant'
ORDER BY TerminDatum ASC, TerminID ASC;
GO


-- Beispiel 5: Aggregationen in einer View speichern.
-- LEFT JOIN erhält auch Abteilungen ohne Ärzte.
-- COUNT(a.ArztID) ergibt dort 0; COUNT(*) würde die erhaltene Zeile mitzählen.
CREATE OR ALTER VIEW dbo.vw_Beispiel_Arztzahlen
AS
SELECT
    ab.AbteilungID,
    ab.Name AS Abteilung,
    COUNT(a.ArztID) AS AnzahlAerzte
FROM dbo.Abteilungen AS ab
LEFT JOIN dbo.Aerzte AS a
    ON ab.AbteilungID = a.AbteilungID
GROUP BY ab.AbteilungID, ab.Name;
GO

-- Eine bereits aggregierte Spalte der View lässt sich außen mit WHERE filtern.
SELECT
    AbteilungID,
    Abteilung,
    AnzahlAerzte
FROM dbo.vw_Beispiel_Arztzahlen
WHERE AnzahlAerzte >= 2
ORDER BY AnzahlAerzte DESC, AbteilungID ASC;
GO


-- Beispiel 6: Eine berechnete Spalte in einer View bereitstellen.
-- DATEDIFF berechnet die Tagesdifferenz abgeschlossener Aufenthalte.
-- Aufnahme und Entlassung am selben Tag ergeben 0 Tage.
CREATE OR ALTER VIEW dbo.vw_Beispiel_Aufenthaltsdauer
AS
SELECT
    AufenthaltID,
    PatientID,
    AufnahmeDatum,
    EntlassungsDatum,
    DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum) AS Aufenthaltstage
FROM dbo.Aufenthalte
WHERE Status = N'abgeschlossen'
  AND EntlassungsDatum IS NOT NULL;
GO

SELECT
    AufenthaltID,
    PatientID,
    Aufenthaltstage
FROM dbo.vw_Beispiel_Aufenthaltsdauer
WHERE Aufenthaltstage >= 10
ORDER BY Aufenthaltstage DESC, AufenthaltID ASC;
GO


-- Beispiel 7: Die Definition einer vorhandenen View mit ALTER VIEW ändern.
-- Voraussetzung: Beispiel 1 wurde ausgeführt.
-- Die gesamte SELECT-Definition wird neu angegeben, hier zusätzlich mit ZimmerID.
ALTER VIEW dbo.vw_Beispiel_Patienten
AS
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum,
    ZimmerID
FROM dbo.Patienten;
GO

SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum,
    ZimmerID
FROM dbo.vw_Beispiel_Patienten
ORDER BY PatientID ASC;
GO


-- Beispiel 8: Eine View entfernen, optional zum Abschluss.
-- DROP VIEW entfernt die gespeicherte Definition; die Tabelle Patienten bleibt erhalten.
-- Zum Ausprobieren den folgenden Kommentarblock entfernen und den Block ausführen.
-- Für spätere Abfragen auf diese View anschließend Beispiel 1 erneut ausführen.
/*
DROP VIEW IF EXISTS dbo.vw_Beispiel_Patienten;
GO
*/


/* Merke:
   CREATE OR ALTER VIEW legt eine View an oder ersetzt ihre SELECT-Definition.
   ALTER VIEW setzt eine vorhandene View voraus.
   GO trennt View-Definition und nachfolgende SELECT-Abfrage.
   Filtern und Sortieren sind auch beim Abfragen der View möglich.
   Die Ergebnisreihenfolge legt ORDER BY in der aufrufenden Abfrage fest.
   Normale Views nehmen keine Parameter entgegen; zusätzliche Filter stehen außen.
*/
