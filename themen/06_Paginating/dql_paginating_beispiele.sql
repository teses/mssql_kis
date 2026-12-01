USE KrankenhausDB;
GO

/* ============================================================
   Paginating in MS SQL Server: OFFSET und FETCH NEXT

   Beispiele zum gemeinsamen Ausprobieren.
   Teilnehmeraufgaben stehen in dql_paginating_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.

   Pagination bedeutet: Ergebnisse seitenweise anzeigen.
   ORDER BY legt die Reihenfolge fest und ist hier Pflicht.
   OFFSET n ROWS überspringt die ersten n sortierten Zeilen.
   FETCH NEXT m ROWS ONLY liefert danach höchstens m Zeilen.
   NEXT bedeutet nicht, dass SQL Server die vorige Seite kennt:
   Jede Abfrage berechnet ihren Ausschnitt erneut über OFFSET.

   OFFSET muss mindestens 0 sein, FETCH NEXT mindestens 1.
   ROW und ROWS sind gleichbedeutend; FIRST und NEXT ebenfalls.
   Beispiel: FETCH NEXT 1 ROW ONLY liefert höchstens eine Zeile.

   Seiten zählen wir ab 1:
   OFFSET = (Seitennummer - 1) * Seitengroesse

   Seite | Seitengröße | OFFSET | Zeilenpositionen
     1   |      5      |    0   |       1 bis 5
     2   |      5      |    5   |       6 bis 10
     3   |      5      |   10   |      11 bis 15

   Zeilenpositionen sind keine IDs: IDs können Lücken haben.
   Die letzte Seite kann kürzer sein. Liegt OFFSET hinter dem
   letzten Ergebnis, wird eine leere Ergebnismenge geliefert.
   ============================================================ */


/* ============================================================
   Beispiele
   ============================================================ */

-- Beispiel 1: Erste Seite mit fünf Patienten.
-- Nichts überspringen und höchstens fünf Zeilen ausgeben.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.Patienten
ORDER BY PatientID ASC
OFFSET 0 ROWS
FETCH NEXT 5 ROWS ONLY;


-- Beispiel 2: Zweite Seite derselben Patientenliste.
-- Reihenfolge und Seitengröße bleiben gleich; nur OFFSET steigt.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.Patienten
ORDER BY PatientID ASC
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY;


-- Beispiel 3: OFFSET ohne FETCH NEXT.
-- Die ersten zehn Zeilen überspringen, danach alle übrigen anzeigen.
SELECT
    PatientID,
    Vorname,
    Nachname
FROM dbo.Patienten
ORDER BY PatientID ASC
OFFSET 10 ROWS;


-- Beispiel 4: Geplante Termine filtern und die zweite Seite anzeigen.
-- WHERE filtert zuerst; OFFSET zählt nur innerhalb dieser Treffer.
-- TerminID macht die Reihenfolge bei gleicher TerminDatum-Angabe eindeutig.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
WHERE Status = 'geplant'
ORDER BY TerminDatum ASC, TerminID ASC
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY;


-- Beispiel 5: Eine Seite über Variablen auswählen.
-- Seite 3 mit fünf Zeilen: (3 - 1) * 5 = 10 Zeilen überspringen.
DECLARE @Seitennummer INT = 3;
DECLARE @Seitengroesse INT = 5;
DECLARE @Offset INT = (@Seitennummer - 1) * @Seitengroesse;

-- Namen können mehrfach vorkommen; PatientID löst Gleichstände auf.
-- So bleiben Seiten bei unveränderten Daten reproduzierbar.
-- Änderungen an den Daten zwischen Abfragen können Seiten verschieben.
SELECT
    PatientID,
    Vorname,
    Nachname
FROM dbo.Patienten
ORDER BY Nachname ASC, Vorname ASC, PatientID ASC
OFFSET @Offset ROWS
FETCH NEXT @Seitengroesse ROWS ONLY;
GO

