USE KrankenhausDB;
GO

/* Komplex – Unterabfragen und Auswertungen über mehrere Schritte – Aufgaben und Musterlösungen
   Grundlage: aufgabe_sql_abfragen.md, neu eingelesener Stand.
   Nur lesende Abfragen; leere Ergebnisse sind je nach Testdaten möglich.
*/

/* Aufgabe 1: Welche Patienten hatten mehr Aufenthalte als der Durchschnitt aller Patienten?
   Lösung: Der Durchschnitt umfasst alle Patienten, auch solche mit null Aufenthalten.
*/
-- Schritt 1: Aufenthaltshäufigkeit pro Patient bestimmen.
;WITH Patientenzahlen AS (
    SELECT p.PatientID, p.Vorname, p.Nachname, COUNT(a.AufenthaltID) AS AnzahlAufenthalte
    FROM dbo.Patienten p
    LEFT JOIN dbo.Aufenthalte a ON a.PatientID = p.PatientID
    GROUP BY p.PatientID, p.Vorname, p.Nachname
)
-- Schritt 2: Mit dem Durchschnitt über alle Patienten vergleichen.
SELECT PatientID, Vorname, Nachname, AnzahlAufenthalte
FROM Patientenzahlen
WHERE AnzahlAufenthalte > (SELECT AVG(CAST(AnzahlAufenthalte AS decimal(12,2))) FROM Patientenzahlen)
ORDER BY AnzahlAufenthalte DESC, PatientID;
GO

/* Aufgabe 2: Welche Ärzte haben mehr Behandlungen durchgeführt als der Durchschnitt ihrer Abteilung?
   Lösung: Ärzte ohne Behandlungen werden im Abteilungsdurchschnitt mit null berücksichtigt.
*/
-- Behandlungen je Arzt zählen, anschließend den Durchschnitt je Abteilung berechnen.
;WITH Arztzahlen AS (
    SELECT ar.ArztID, ar.AbteilungID, ar.Vorname, ar.Nachname,
           COUNT(b.BehandlungID) AS AnzahlBehandlungen
    FROM dbo.Aerzte ar
    LEFT JOIN dbo.Behandlungen b ON b.ArztID = ar.ArztID
    GROUP BY ar.ArztID, ar.AbteilungID, ar.Vorname, ar.Nachname
), Vergleich AS (
    SELECT *, AVG(CAST(AnzahlBehandlungen AS decimal(12,2)))
              OVER (PARTITION BY AbteilungID) AS Abteilungsdurchschnitt
    FROM Arztzahlen
)
SELECT v.ArztID, v.Vorname, v.Nachname, ab.Name AS Abteilung,
       v.AnzahlBehandlungen, v.Abteilungsdurchschnitt
FROM Vergleich v
JOIN dbo.Abteilungen ab ON ab.AbteilungID = v.AbteilungID
WHERE v.AnzahlBehandlungen > v.Abteilungsdurchschnitt
ORDER BY ab.Name, v.AnzahlBehandlungen DESC, v.ArztID;
GO

/* Aufgabe 3: Welches Medikament wurde innerhalb jeder Abteilung am häufigsten verordnet?
   Lösung: Die Abteilung folgt dem behandelnden Arzt. Bei Gleichstand werden alle Spitzenreiter ausgegeben; Abteilungen ohne Verordnungen fehlen.
*/
-- Verordnungen je Abteilung und Katalogartikel zählen.
;WITH Medikamentzahlen AS (
    SELECT ar.AbteilungID, m.MedikamentID, m.Name, COUNT(*) AS AnzahlVerordnungen
    FROM dbo.Medikamentenverordnungen v
    JOIN dbo.Medikamente m ON m.MedikamentID = v.MedikamentID
    JOIN dbo.Behandlungen b ON b.BehandlungID = v.BehandlungID
    JOIN dbo.Aerzte ar ON ar.ArztID = b.ArztID
    GROUP BY ar.AbteilungID, m.MedikamentID, m.Name
), Rangfolge AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY AbteilungID
                                ORDER BY AnzahlVerordnungen DESC) AS Rang
    FROM Medikamentzahlen
)
SELECT ab.Name AS Abteilung, r.MedikamentID, r.Name AS Medikament, r.AnzahlVerordnungen
FROM Rangfolge r
JOIN dbo.Abteilungen ab ON ab.AbteilungID = r.AbteilungID
WHERE r.Rang = 1
ORDER BY ab.Name, r.MedikamentID;
GO

/* Aufgabe 4: Welche drei Stationen haben die längste durchschnittliche Aufenthaltsdauer?
   Lösung: Abgeschlossene Aufenthalte auswerten. Bei gleichem Durchschnitt entscheidet StationID, sodass höchstens drei Stationen erscheinen.
*/
SELECT TOP (3) s.StationID, s.Name AS Station,
       AVG(CAST(DATEDIFF(day, a.AufnahmeDatum, a.EntlassungsDatum) AS decimal(10,2))) AS DurchschnittTage
FROM dbo.Stationen s
JOIN dbo.Aufenthalte a ON a.StationID = s.StationID
WHERE a.Status = 'abgeschlossen' AND a.EntlassungsDatum IS NOT NULL
GROUP BY s.StationID, s.Name
ORDER BY DurchschnittTage DESC, s.StationID;
GO

/* Aufgabe 5: Welche Patienten wurden innerhalb von 30 Tagen nach ihrer Entlassung erneut aufgenommen?
   Lösung: Die unmittelbar folgende Aufnahme desselben Patienten prüfen, auch bei Stationswechsel. Derselbe Kalendertag zählt als Abstand 0.
*/
-- LEAD liefert den nächsten Aufenthalt in der zeitlichen Reihenfolge des Patienten.
;WITH Reihenfolge AS (
    SELECT PatientID, AufenthaltID, EntlassungsDatum,
           LEAD(AufenthaltID) OVER (PARTITION BY PatientID ORDER BY AufnahmeDatum, AufenthaltID) AS NaechsterAufenthaltID,
           LEAD(AufnahmeDatum) OVER (PARTITION BY PatientID ORDER BY AufnahmeDatum, AufenthaltID) AS NaechsteAufnahme
    FROM dbo.Aufenthalte
)
SELECT p.PatientID, p.Vorname, p.Nachname, r.AufenthaltID,
       r.EntlassungsDatum, r.NaechsterAufenthaltID, r.NaechsteAufnahme,
       DATEDIFF(day, r.EntlassungsDatum, r.NaechsteAufnahme) AS TageBisWiederaufnahme
FROM Reihenfolge r
JOIN dbo.Patienten p ON p.PatientID = r.PatientID
WHERE r.EntlassungsDatum IS NOT NULL
  AND r.NaechsteAufnahme >= r.EntlassungsDatum
  AND r.NaechsteAufnahme <= DATEADD(day, 30, r.EntlassungsDatum)
ORDER BY p.PatientID, r.EntlassungsDatum;
GO

/* Aufgabe 6: Welche Patienten wurden von Ärzten aus mindestens drei verschiedenen Abteilungen behandelt?
   Lösung: Unterschiedliche Abteilungen der behandelnden Ärzte zählen, nicht die Zahl der Behandlungen.
*/
SELECT p.PatientID, p.Vorname, p.Nachname,
       COUNT(DISTINCT ar.AbteilungID) AS AnzahlAbteilungen
FROM dbo.Patienten p
JOIN dbo.Behandlungen b ON b.PatientID = p.PatientID
JOIN dbo.Aerzte ar ON ar.ArztID = b.ArztID
GROUP BY p.PatientID, p.Vorname, p.Nachname
HAVING COUNT(DISTINCT ar.AbteilungID) >= 3
ORDER BY AnzahlAbteilungen DESC, p.PatientID;
GO

/* Aufgabe 7: Welche Patienten haben gleichzeitig mehrere laufende Medikamentenverordnungen?
   Lösung: Zum Stichtag mindestens zwei verschiedene Medikamente mit laufender Verordnung. EndDatum gilt einschließlich; NULL bedeutet kein bekanntes Ende. Stichtag passend zu den Testdaten gewählt.
*/
DECLARE @VerordnungsStichtag date = '20261006';
SELECT p.PatientID, p.Vorname, p.Nachname,
       COUNT(DISTINCT v.MedikamentID) AS AnzahlLaufendeMedikamente
FROM dbo.Patienten p
JOIN dbo.Behandlungen b ON b.PatientID = p.PatientID
JOIN dbo.Medikamentenverordnungen v ON v.BehandlungID = b.BehandlungID
WHERE v.StartDatum <= @VerordnungsStichtag
  AND (v.EndDatum IS NULL OR v.EndDatum >= @VerordnungsStichtag)
GROUP BY p.PatientID, p.Vorname, p.Nachname
HAVING COUNT(DISTINCT v.MedikamentID) > 1
ORDER BY AnzahlLaufendeMedikamente DESC, p.PatientID;
GO

/* Aufgabe 8: Wie hat sich die Anzahl der Aufnahmen je Station gegenüber dem Vormonat verändert?
   Lösung: Alle Monate zwischen erster und letzter Aufnahme berücksichtigen, auch Monate mit null Aufnahmen. Beim ersten Monat ist der Vormonatswert unbekannt. Prozentänderung bei Vormonat 0 bleibt NULL.
*/
-- Einen lückenlosen Monatskalender für den gesamten Datenzeitraum erzeugen.
;WITH Grenzen AS (
    SELECT DATEFROMPARTS(YEAR(MIN(AufnahmeDatum)), MONTH(MIN(AufnahmeDatum)), 1) AS ErsterMonat,
           DATEFROMPARTS(YEAR(MAX(AufnahmeDatum)), MONTH(MAX(AufnahmeDatum)), 1) AS LetzterMonat
    FROM dbo.Aufenthalte
), Monate AS (
    SELECT ErsterMonat AS Monat FROM Grenzen WHERE ErsterMonat IS NOT NULL
    UNION ALL
    SELECT DATEADD(month, 1, m.Monat)
    FROM Monate m CROSS JOIN Grenzen g
    WHERE m.Monat < g.LetzterMonat
), Aufnahmen AS (
    SELECT StationID, DATEFROMPARTS(YEAR(AufnahmeDatum), MONTH(AufnahmeDatum), 1) AS Monat,
           COUNT(*) AS Anzahl
    FROM dbo.Aufenthalte
    GROUP BY StationID, DATEFROMPARTS(YEAR(AufnahmeDatum), MONTH(AufnahmeDatum), 1)
), Monatszahlen AS (
    -- Für jede Station auch Monate ohne Aufnahmen mit 0 ausgeben.
    SELECT s.StationID, s.Name AS Station, m.Monat, COALESCE(a.Anzahl, 0) AS Anzahl
    FROM dbo.Stationen s CROSS JOIN Monate m
    LEFT JOIN Aufnahmen a ON a.StationID = s.StationID AND a.Monat = m.Monat
), Vergleich AS (
    SELECT *, LAG(Anzahl) OVER (PARTITION BY StationID ORDER BY Monat) AS AnzahlVormonat
    FROM Monatszahlen
)
SELECT StationID, Station, Monat, Anzahl, AnzahlVormonat,
       Anzahl - AnzahlVormonat AS AenderungAbsolut,
       CAST(100.0 * (Anzahl - AnzahlVormonat) / NULLIF(AnzahlVormonat, 0) AS decimal(12,2)) AS AenderungProzent
FROM Vergleich
ORDER BY StationID, Monat
OPTION (MAXRECURSION 0);
GO

/* Aufgabe 9: Wie hoch ist der Anteil abgesagter Termine je Arzt?
   Lösung: Anteil an allen gespeicherten Terminen, einschließlich geplanten und durchgeführten. Ärzte ohne Termine erhalten NULL als Anteil.
*/
SELECT ar.ArztID, ar.Vorname, ar.Nachname, COUNT(t.TerminID) AS AnzahlTermine,
       SUM(CASE WHEN t.Status = 'abgesagt' THEN 1 ELSE 0 END) AS AnzahlAbgesagt,
       CAST(100.0 * SUM(CASE WHEN t.Status = 'abgesagt' THEN 1 ELSE 0 END)
            / NULLIF(COUNT(t.TerminID), 0) AS decimal(6,2)) AS AnteilAbgesagtProzent
FROM dbo.Aerzte ar
LEFT JOIN dbo.Termine t ON t.ArztID = ar.ArztID
GROUP BY ar.ArztID, ar.Vorname, ar.Nachname
ORDER BY AnteilAbgesagtProzent DESC, ar.ArztID;
GO

/* Aufgabe 10: Welche Diagnosekombinationen treten gemeinsam in derselben Behandlung am häufigsten auf?
   Lösung: Paare unterschiedlicher ICD-Codes betrachten. Katalogvarianten desselben Codes werden zusammengefasst; A+B zählt ebenso wie B+A nur einmal.
*/
-- Pro Behandlung jeden ICD-Code nur einmal berücksichtigen.
;WITH Behandlungscodes AS (
    SELECT DISTINCT bd.BehandlungID, d.ICDCode
    FROM dbo.Behandlungsdiagnosen bd
    JOIN dbo.Diagnosen d ON d.DiagnoseID = bd.DiagnoseID
)
-- Selbstverknüpfung bildet jedes ungeordnete Paar nur in einer Reihenfolge.
SELECT a.ICDCode AS DiagnoseCode1, b.ICDCode AS DiagnoseCode2,
       COUNT(*) AS AnzahlGemeinsameBehandlungen
FROM Behandlungscodes a
JOIN Behandlungscodes b ON b.BehandlungID = a.BehandlungID AND a.ICDCode < b.ICDCode
GROUP BY a.ICDCode, b.ICDCode
ORDER BY AnzahlGemeinsameBehandlungen DESC, DiagnoseCode1, DiagnoseCode2;
GO

