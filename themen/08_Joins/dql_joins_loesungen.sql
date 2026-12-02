USE KrankenhausDB;
GO

/* ============================================================
   JOINs in MS SQL Server: Lösungen

   Musterlösungen zu den sieben Aufgaben in dql_joins_aufgaben.sql.
   Alle Abfragen lesen nur Daten.
   Abfragen nach fehlenden Zuordnungen können je nach Testdaten leer bleiben.
   ============================================================ */


/* Aufgabe 1: Ärzte mit Abteilungsnamen */

-- AbteilungID verbindet jeden Arzt mit seiner Abteilung.
SELECT
    a.ArztID,
    a.Vorname,
    a.Nachname,
    ab.Name AS Abteilung
FROM dbo.Aerzte AS a
INNER JOIN dbo.Abteilungen AS ab
    ON a.AbteilungID = ab.AbteilungID
ORDER BY Abteilung ASC, a.Nachname ASC, a.Vorname ASC, a.ArztID ASC;


/* Aufgabe 2: Alle Patienten mit Zimmer und Station */

-- Beide LEFT JOINs erhalten Patienten ohne Zimmerzuweisung.
-- Ein INNER JOIN auf Stationen würde diese Patienten wieder ausschließen.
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
    ON z.StationID = s.StationID
ORDER BY p.PatientID ASC;


/* Aufgabe 3: Alle Zimmer mit zugeordneten Patienten */

-- RIGHT JOIN erhält alle Zimmer aus der rechten Tabelle.
-- Zimmer ohne Patienten erscheinen mit NULL in den Patientenspalten.
SELECT
    z.ZimmerID,
    z.ZimmerNr,
    p.PatientID,
    p.Vorname,
    p.Nachname
FROM dbo.Patienten AS p
RIGHT JOIN dbo.Zimmer AS z
    ON p.ZimmerID = z.ZimmerID
ORDER BY z.ZimmerID ASC, p.PatientID ASC;


/* Aufgabe 4: Vollständige Übersicht der Patienten und Zimmer */

-- FULL OUTER JOIN erhält neben den passenden Paaren alle Zeilen ohne Partner.
-- ZimmerID aus Zimmer ausgeben, damit auch Zimmer ohne Patienten sichtbar sind.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    z.ZimmerID,
    z.ZimmerNr
FROM dbo.Patienten AS p
FULL OUTER JOIN dbo.Zimmer AS z
    ON p.ZimmerID = z.ZimmerID
ORDER BY p.PatientID ASC, z.ZimmerID ASC;


/* Aufgabe 5: Ärzte ohne gespeicherte Behandlung */

-- Die BehandlungID kann in gespeicherten Behandlungen nicht NULL sein.
-- Nach dem LEFT JOIN bedeutet NULL an dieser Stelle: kein passender Datensatz.
SELECT
    a.ArztID,
    a.Vorname,
    a.Nachname
FROM dbo.Aerzte AS a
LEFT JOIN dbo.Behandlungen AS b
    ON a.ArztID = b.ArztID
WHERE b.BehandlungID IS NULL
ORDER BY a.Nachname ASC, a.Vorname ASC, a.ArztID ASC;


/* Aufgabe 6: Diagnosen der Behandlungen */

-- Die Zuordnungstabelle verbindet die beiden Seiten der n:m-Beziehung.
-- Mehrere Diagnosen erzeugen mehrere Ergebniszeilen für dieselbe Behandlung.
SELECT
    b.BehandlungID,
    b.Datum,
    d.ICDCode,
    d.Bezeichnung AS Diagnose
FROM dbo.Behandlungen AS b
INNER JOIN dbo.Behandlungsdiagnosen AS bd
    ON b.BehandlungID = bd.BehandlungID
INNER JOIN dbo.Diagnosen AS d
    ON bd.DiagnoseID = d.DiagnoseID
ORDER BY b.BehandlungID ASC, d.DiagnoseID ASC;


/* Aufgabe 7: Anzahl der Ärzte je Abteilung */

-- LEFT JOIN erhält Abteilungen ohne Ärzte; COUNT(a.ArztID) liefert dort 0.
-- ID und Name im GROUP BY halten auch gleichnamige Abteilungen auseinander.
SELECT
    ab.AbteilungID,
    ab.Name AS Abteilung,
    COUNT(a.ArztID) AS AnzahlAerzte
FROM dbo.Abteilungen AS ab
LEFT JOIN dbo.Aerzte AS a
    ON ab.AbteilungID = a.AbteilungID
GROUP BY ab.AbteilungID, ab.Name
ORDER BY AnzahlAerzte DESC, ab.AbteilungID ASC;
