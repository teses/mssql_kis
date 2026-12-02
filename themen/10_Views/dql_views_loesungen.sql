USE KrankenhausDB;
GO

/* ============================================================
   Views in MS SQL Server: Lösungen

   Musterlösungen zu den sieben Aufgaben in dql_views_aufgaben.sql.
   Die Lösungen verwenden View-Namen mit dem Präfix vw_Aufgabe_.
   Jede Definition wird mit GO von der anschließenden Abfrage getrennt.
   Aufgabe 7 setzt die View aus Aufgabe 1 voraus.
   ============================================================ */


/* Aufgabe 1: Eine Patienten-View anlegen */

-- Die View stellt die vier vorgegebenen Patientenspalten bereit.
CREATE OR ALTER VIEW dbo.vw_Aufgabe_Patienten
AS
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.Patienten;
GO

-- Die Sortierung gehört zur Abfrage auf die View.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.vw_Aufgabe_Patienten
ORDER BY Nachname ASC, Vorname ASC, PatientID ASC;
GO


/* Aufgabe 2: Eine View für geplante Termine */

-- Der Filter in der Definition gilt für jede Abfrage dieser View.
CREATE OR ALTER VIEW dbo.vw_Aufgabe_GeplanteTermine
AS
SELECT
    TerminID,
    PatientID,
    ArztID,
    TerminDatum,
    Status
FROM dbo.Termine
WHERE Status = N'geplant';
GO

SELECT
    TerminID,
    PatientID,
    ArztID,
    TerminDatum,
    Status
FROM dbo.vw_Aufgabe_GeplanteTermine
ORDER BY TerminDatum ASC, TerminID ASC;
GO


/* Aufgabe 3: Ärzte mit Abteilungsnamen */

-- INNER JOIN verbindet die Arztstammdaten mit dem Abteilungsnamen.
CREATE OR ALTER VIEW dbo.vw_Aufgabe_ArztAbteilungen
AS
SELECT
    a.ArztID,
    a.Vorname,
    a.Nachname,
    ab.AbteilungID,
    ab.Name AS Abteilung
FROM dbo.Aerzte AS a
INNER JOIN dbo.Abteilungen AS ab
    ON a.AbteilungID = ab.AbteilungID;
GO

SELECT
    ArztID,
    Vorname,
    Nachname,
    AbteilungID,
    Abteilung
FROM dbo.vw_Aufgabe_ArztAbteilungen
ORDER BY Abteilung ASC, Nachname ASC, Vorname ASC, ArztID ASC;
GO


/* Aufgabe 4: Alle Patienten mit Zimmer und Station */

-- Beide LEFT JOINs erhalten Patienten ohne Zimmerzuweisung.
CREATE OR ALTER VIEW dbo.vw_Aufgabe_PatientenZimmer
AS
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    z.ZimmerNr,
    s.Name AS Station
FROM dbo.Patienten AS p
LEFT JOIN dbo.Zimmer AS z
    ON p.ZimmerID = z.ZimmerID
LEFT JOIN dbo.Stationen AS s
    ON z.StationID = s.StationID;
GO

SELECT
    PatientID,
    Vorname,
    Nachname,
    ZimmerNr,
    Station
FROM dbo.vw_Aufgabe_PatientenZimmer
ORDER BY PatientID ASC;
GO


/* Aufgabe 5: Behandlungszahlen je Arzt */

-- LEFT JOIN erhält alle Ärzte; COUNT(b.BehandlungID) liefert ohne Treffer 0.
-- ID und Namen im GROUP BY halten auch gleichnamige Ärzte auseinander.
CREATE OR ALTER VIEW dbo.vw_Aufgabe_Behandlungszahlen
AS
SELECT
    a.ArztID,
    a.Vorname,
    a.Nachname,
    COUNT(b.BehandlungID) AS AnzahlBehandlungen
FROM dbo.Aerzte AS a
LEFT JOIN dbo.Behandlungen AS b
    ON a.ArztID = b.ArztID
GROUP BY a.ArztID, a.Vorname, a.Nachname;
GO

SELECT
    ArztID,
    Vorname,
    Nachname,
    AnzahlBehandlungen
FROM dbo.vw_Aufgabe_Behandlungszahlen
ORDER BY AnzahlBehandlungen DESC, ArztID ASC;
GO


/* Aufgabe 6: Aufenthaltsdauer als berechnete View-Spalte */

-- Die View liefert abgeschlossene Aufenthalte und ihre Tagesdifferenz.
CREATE OR ALTER VIEW dbo.vw_Aufgabe_Aufenthaltsdauer
AS
SELECT
    AufenthaltID,
    PatientID,
    StationID,
    AufnahmeDatum,
    EntlassungsDatum,
    DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum) AS Aufenthaltstage
FROM dbo.Aufenthalte
WHERE Status = N'abgeschlossen'
  AND EntlassungsDatum IS NOT NULL;
GO

-- Aufenthaltstage ist hier eine Spalte der View und kann mit WHERE gefiltert werden.
SELECT
    AufenthaltID,
    PatientID,
    StationID,
    AufnahmeDatum,
    EntlassungsDatum,
    Aufenthaltstage
FROM dbo.vw_Aufgabe_Aufenthaltsdauer
WHERE Aufenthaltstage >= 10
ORDER BY Aufenthaltstage DESC, AufenthaltID ASC;
GO


/* Aufgabe 7: Die Patienten-View erweitern */

-- Die vollständige Definition ersetzt die bisherige und ergänzt ZimmerID.
-- Die View muss bereits durch Aufgabe 1 angelegt worden sein.
ALTER VIEW dbo.vw_Aufgabe_Patienten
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
FROM dbo.vw_Aufgabe_Patienten
ORDER BY PatientID ASC;
GO
