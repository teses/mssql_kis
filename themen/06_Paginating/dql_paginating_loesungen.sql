USE KrankenhausDB;
GO

/* ============================================================
   Paginating in MS SQL Server: Lösungen

   Musterlösungen zu den fünf Aufgaben in dql_paginating_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.
   OFFSET = (Seitennummer - 1) * Seitengroesse
   ============================================================ */


/* Aufgabe 1: Erste Patientenseite */

-- Seite 1: keine Zeilen überspringen, höchstens zehn ausgeben.
SELECT
    PatientID,
    Vorname,
    Nachname
FROM dbo.Patienten
ORDER BY PatientID ASC
OFFSET 0 ROWS
FETCH NEXT 10 ROWS ONLY;


/* Aufgabe 2: Dritte Seite einer alphabetischen Patientenliste */

-- (3 - 1) * 5 = 10 Zeilen überspringen.
-- PatientID sorgt auch bei gleichen Namen für eine eindeutige Reihenfolge.
SELECT
    PatientID,
    Vorname,
    Nachname
FROM dbo.Patienten
ORDER BY Nachname ASC, Vorname ASC, PatientID ASC
OFFSET 10 ROWS
FETCH NEXT 5 ROWS ONLY;


/* Aufgabe 3: Geplante Termine, späteste zuerst */

-- Zuerst filtern, dann absteigend sortieren und fünf Treffer überspringen.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
WHERE Status = 'geplant'
ORDER BY TerminDatum DESC, TerminID DESC
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY;


/* Aufgabe 4: Alle Patienten ab Zeilenposition 21 */

-- Ohne FETCH NEXT werden nach OFFSET alle übrigen Zeilen ausgegeben.
SELECT
    PatientID,
    Vorname,
    Nachname
FROM dbo.Patienten
ORDER BY PatientID ASC
OFFSET 20 ROWS;


/* Aufgabe 5: Seitennummer und Seitengröße als Variablen */

-- (4 - 1) * 8 = 24 aktive Aufenthalte überspringen.
DECLARE @Seitennummer INT = 4;
DECLARE @Seitengroesse INT = 8;
DECLARE @Offset INT = (@Seitennummer - 1) * @Seitengroesse;

-- AufenthaltID löst Gleichstände beim Aufnahmedatum auf.
SELECT
    AufenthaltID,
    PatientID,
    AufnahmeDatum,
    Status
FROM dbo.Aufenthalte
WHERE Status = 'aktiv'
ORDER BY AufnahmeDatum ASC, AufenthaltID ASC
OFFSET @Offset ROWS
FETCH NEXT @Seitengroesse ROWS ONLY;
GO

-- Zusatzfrage: Bei nur 20 aktiven Aufenthalten bleibt Seite 4 leer,
-- weil OFFSET 24 bereits alle passenden Zeilen überspringt.
