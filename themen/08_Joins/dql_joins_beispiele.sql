USE KrankenhausDB;
GO

/* ============================================================
   JOINs in MS SQL Server: Beispiele

   Acht Beispiele zum gemeinsamen Ausprobieren.
   Alle Abfragen lesen nur Daten.

   JOIN verbindet Zeilen aus mehreren Tabellen über eine Bedingung.
   ON beschreibt die Zuordnung, meist Fremdschlüssel = Primärschlüssel.
   Tabellenaliase wie p und z machen die Spaltenzuordnung sichtbar.
   Mehrere passende Zeilen erzeugen mehrere Ergebniszeilen.
   ============================================================ */


-- Beispiel 1: INNER JOIN - Patienten mit ihrer Versicherung anzeigen.
-- Nur Zeilen mit einem passenden Partner in beiden Tabellen erscheinen.
-- VersicherungID verweist vom Patienten auf seine Versicherung.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    v.Name AS Versicherung
FROM dbo.Patienten AS p
INNER JOIN dbo.Versicherungen AS v ON p.VersicherungID = v.VersicherungID
ORDER BY p.Nachname ASC, p.Vorname ASC, p.PatientID ASC;


-- Beispiel 2: LEFT JOIN - alle Patienten mit optionaler Zimmerangabe.
-- Alle Patienten aus der linken Tabelle bleiben erhalten.
-- Ohne Zimmerzuweisung sind die ausgegebenen Zimmerspalten NULL.
-- Bei einem INNER JOIN würden Patienten ohne Zimmer fehlen.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    z.ZimmerNr,
    z.Zimmertyp
FROM dbo.Patienten AS p
LEFT JOIN dbo.Zimmer AS z
    ON p.ZimmerID = z.ZimmerID
ORDER BY p.PatientID ASC;


-- Beispiel 3: RIGHT JOIN - alle Zimmer mit zugeordneten Patienten.
-- Die Tabellen stehen wie in Beispiel 2, aber nun bleibt die rechte erhalten.
-- Zimmer ohne zugeordnete Patienten erscheinen mit NULL bei den Patientenspalten.
-- Mehrere zugeordnete Patienten erzeugen mehrere Zeilen für dasselbe Zimmer.
-- Gleichwertig wäre: Zimmer AS z LEFT JOIN Patienten AS p mit derselben Bedingung.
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


-- Beispiel 4: FULL OUTER JOIN - alle Patienten und alle Zimmer.
-- Passende Zeilen werden verbunden; Zeilen ohne Partner bleiben beidseitig erhalten.
-- Ohne Zimmer fehlen die Zimmerwerte; ohne Patient fehlen die Patientenwerte.
-- Die Zuordnung stammt aus Patienten.ZimmerID, nicht aus den Aufenthalten.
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


-- Beispiel 5: LEFT JOIN mit IS NULL - Patienten ohne gespeicherten Termin.
-- LEFT JOIN erhält zunächst alle Patienten, auch ohne Treffer in Termine.
-- TerminID ist ein nicht leerer Primärschlüssel; NULL zeigt hier fehlende Treffer.
-- Patienten mit mindestens einem Termin werden durch WHERE ausgeschlossen.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname
FROM dbo.Patienten AS p
LEFT JOIN dbo.Termine AS t
    ON p.PatientID = t.PatientID
WHERE t.TerminID IS NULL
ORDER BY p.PatientID ASC;


-- Beispiel 6: Mehrere INNER JOINs - Termine mit Patienten- und Arztnamen.
-- Termine verbindet PatientID und ArztID mit den jeweiligen Stammdaten.
-- Unterschiedliche Spaltenaliase unterscheiden die beiden Vor- und Nachnamen.
SELECT
    t.TerminID,
    t.TerminDatum,
    t.Status,
    p.Vorname AS PatientVorname,
    p.Nachname AS PatientNachname,
    a.Vorname AS ArztVorname,
    a.Nachname AS ArztNachname
FROM dbo.Termine AS t
INNER JOIN dbo.Patienten AS p
    ON t.PatientID = p.PatientID
INNER JOIN dbo.Aerzte AS a
    ON t.ArztID = a.ArztID
ORDER BY t.TerminDatum ASC, t.TerminID ASC;


-- Beispiel 7: Eine n:m-Beziehung über eine Zuordnungstabelle verbinden.
-- Eine Behandlung kann mehrere Diagnosen haben; eine Diagnose kann bei
-- mehreren Behandlungen vorkommen. Behandlungsdiagnosen speichert die Paare.
-- Das Ergebnis enthält eine Zeile je Behandlung-Diagnose-Zuordnung.
-- Behandlungen ohne Diagnosezuordnung erscheinen bei diesen INNER JOINs nicht.
SELECT
    b.BehandlungID,
    b.PatientID,
    b.Datum,
    d.ICDCode,
    d.Bezeichnung AS Diagnose
FROM dbo.Behandlungen AS b
INNER JOIN dbo.Behandlungsdiagnosen AS bd
    ON b.BehandlungID = bd.BehandlungID
INNER JOIN dbo.Diagnosen AS d
    ON bd.DiagnoseID = d.DiagnoseID
ORDER BY b.BehandlungID ASC, d.DiagnoseID ASC;


-- Beispiel 8: LEFT JOIN mit GROUP BY - Patientenzahl je Versicherung.
-- Alle Versicherungen bleiben erhalten, auch solche ohne Patienten.
-- COUNT(p.PatientID) zählt nur passende Patienten und liefert sonst 0.
-- COUNT(*) würde die erhaltene Zeile ohne Patienten mitzählen und 1 liefern.
-- Gruppieren nach ID und Name hält gleichnamige Versicherungen auseinander.
SELECT
    v.VersicherungID,
    v.Name AS Versicherung,
    COUNT(p.PatientID) AS AnzahlPatienten
FROM dbo.Versicherungen AS v
LEFT JOIN dbo.Patienten AS p
    ON v.VersicherungID = p.VersicherungID
GROUP BY v.VersicherungID, v.Name
ORDER BY AnzahlPatienten DESC, v.VersicherungID ASC;


/* Merke:
   INNER JOIN: nur passende Zeilenpaare.
   LEFT JOIN: alle linken Zeilen, ergänzt um passende rechte Zeilen.
   RIGHT JOIN: alle rechten Zeilen, ergänzt um passende linke Zeilen.
   FULL OUTER JOIN: passende Paare und alle Zeilen ohne Partner beider Seiten.
   Fehlende Partner werden in den jeweiligen Spalten als NULL ausgegeben.
   WHERE filtert das Ergebnis der Verknüpfung. Bedingungen auf rechte Spalten
   können bei einem LEFT JOIN die erhaltenen Zeilen ohne Partner entfernen.
*/


-- Beispiel 9
-- Zimmer die nicht belegt sind
SELECT
    *
FROM dbo.Patienten AS p
RIGHT JOIN dbo.Zimmer AS z ON p.ZimmerID = z.ZimmerID
WHERE p.ZimmerID IS NULL
ORDER BY p.PatientID ASC 


-- Termine eines Arztes mit Patientendaten, Zimmer und Versicherung
SELECT 
	Aerzte.ArztID,
	Aerzte.Vorname AS ArztVorname,
	Aerzte.Nachname AS ArztNachname,
	Termine.TerminID,
	Termine.PatientID, 
	Termine.TerminDatum,
	Termine.Status AS TerminStatus,
	Patienten.PatientID,
	Patienten.Vorname AS PatientVorname,
	Patienten.Nachname AS PatientNachname,
	Patienten.ZimmerID,
	Zimmer.*,
	Versicherungen.* 
FROM Aerzte 
INNER JOIN Termine ON Aerzte.ArztID = Termine.ArztID 
INNER JOIN Patienten ON Termine.PatientID = Patienten.PatientID
LEFT JOIN Zimmer ON Patienten.ZimmerID = Zimmer.ZimmerID
INNER JOIN Versicherungen ON Patienten.VersicherungID = Versicherungen.VersicherungID
WHERE 
	Status = 'geplant'
	AND Aerzte.ArztID = 2