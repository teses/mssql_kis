USE KrankenhausDB;
GO

/* ============================================================
   SQL-Übungsaufgaben mit Lösungen: Einen Patienten kennenlernen

   Verwende für alle Aufgaben denselben Patienten. Die PatientID kannst
   du unten ändern. PatientID = 1 ist in den generierten Testdaten vorhanden.
   Unter jeder Aufgabenstellung steht eine kommentierte Musterlösung.
   Alle Lösungen lesen nur Daten.

   Hinweis: @PatientID gilt nur innerhalb desselben SQL-Batches.
   Führe die DECLARE-Anweisung zusammen mit deinen Abfragen aus und
   setze dazwischen kein GO. Nicht jeder Patient hat Daten in jeder Tabelle.
   ============================================================ */

-- Gemeinsame Auswahl für alle folgenden Abfragen.
DECLARE @PatientID int = 1;

/* ============================================================
   Einfach – Stammdaten und Filter
   ============================================================ */

/* Aufgabe 1: Stammdaten
   Zeige PatientID, Vorname, Nachname und Geburtsdatum des ausgewählten
   Patienten. Verwende @PatientID in der WHERE-Bedingung.
*/

-- Lösung: Nach der gemeinsamen PatientID filtern.
SELECT PatientID, Vorname, Nachname, Geburtsdatum
FROM dbo.Patienten
WHERE PatientID = @PatientID;



/* Aufgabe 2: Aufenthalte
   Zeige alle Aufenthalte dieses Patienten, einschließlich AufnahmeDatum,
   EntlassungsDatum und Status. Sortiere nach AufnahmeDatum absteigend.
*/

-- Lösung: Alle Aufenthalte dieses Patienten anzeigen, die neuesten zuerst.
SELECT AufenthaltID, StationID, AufnahmeDatum, EntlassungsDatum, Status
FROM dbo.Aufenthalte
WHERE PatientID = @PatientID
ORDER BY AufnahmeDatum DESC, AufenthaltID DESC;



/* Aufgabe 3: Termine
   Zeige alle Termine dieses Patienten, einschließlich TerminDatum und
   Status. Sortiere chronologisch nach TerminDatum.
*/

-- Lösung: Die gespeicherten Termine unabhängig von ihrem Status chronologisch anzeigen.
SELECT TerminID, ArztID, TerminDatum, Status
FROM dbo.Termine
WHERE PatientID = @PatientID
ORDER BY TerminDatum ASC, TerminID ASC;



/* ============================================================
   Mittel – Zugehörige Informationen verbinden
   ============================================================ */

/* Aufgabe 4: Versicherung
   Zeige Vorname, Nachname und den Namen der Krankenkasse dieses Patienten.
*/

-- Lösung: Die Krankenkasse über VersicherungID verbinden.
SELECT p.Vorname, p.Nachname, v.Name AS Krankenkasse
FROM dbo.Patienten AS p
JOIN dbo.Versicherungen AS v ON v.VersicherungID = p.VersicherungID
WHERE p.PatientID = @PatientID;



/* Aufgabe 5: Aktuelles Zimmer
   Zeige den Patienten mit seiner aktuellen ZimmerNr, dem Stationsnamen
   und dem Abteilungsnamen. Der Patient soll auch erscheinen, wenn ihm
   kein Zimmer zugeordnet ist. Verwende dafür LEFT JOIN.
   Hinweis: Die aktuelle Zimmerzuordnung steht in dbo.Patienten;
   frühere Zimmer sind im Schema nicht gespeichert.
*/

-- Lösung: Alle Verknüpfungen nach dem Patienten als LEFT JOIN ausführen, damit er auch ohne Zimmer erscheint.
SELECT p.PatientID, p.Vorname, p.Nachname,
       z.ZimmerNr, s.Name AS Station, ab.Name AS Abteilung
FROM dbo.Patienten AS p
LEFT JOIN dbo.Zimmer AS z ON z.ZimmerID = p.ZimmerID
LEFT JOIN dbo.Stationen AS s ON s.StationID = z.StationID
LEFT JOIN dbo.Abteilungen AS ab ON ab.AbteilungID = s.AbteilungID
WHERE p.PatientID = @PatientID;



/* Aufgabe 6: Behandlungen und Ärzte
   Zeige alle Behandlungen dieses Patienten mit Datum, Beschreibung,
   Vor- und Nachname des behandelnden Arztes sowie dessen Abteilung.
   Sortiere nach Behandlungsdatum absteigend.
*/

-- Lösung: Behandlungen mit dem behandelnden Arzt und dessen Abteilung verbinden.
SELECT b.BehandlungID, b.Datum, b.Beschreibung,
       ar.Vorname AS ArztVorname, ar.Nachname AS ArztNachname,
       ab.Name AS Abteilung
FROM dbo.Behandlungen AS b
JOIN dbo.Aerzte AS ar ON ar.ArztID = b.ArztID
JOIN dbo.Abteilungen AS ab ON ab.AbteilungID = ar.AbteilungID
WHERE b.PatientID = @PatientID
ORDER BY b.Datum DESC, b.BehandlungID DESC;



/* Aufgabe 7: Diagnosen
   Welche Diagnosen wurden bei diesem Patienten dokumentiert?
   Zeige ICDCode und Bezeichnung. Jede Kombination aus ICDCode und
   Bezeichnung soll nur einmal erscheinen. Verwende DISTINCT.
*/

-- Lösung: DISTINCT entfernt wiederholte Kombinationen aus ICDCode und Bezeichnung.
SELECT DISTINCT d.ICDCode, d.Bezeichnung
FROM dbo.Behandlungen AS b
JOIN dbo.Behandlungsdiagnosen AS bd ON bd.BehandlungID = b.BehandlungID
JOIN dbo.Diagnosen AS d ON d.DiagnoseID = bd.DiagnoseID
WHERE b.PatientID = @PatientID
ORDER BY d.ICDCode, d.Bezeichnung;



/* Aufgabe 8: Medikamente
   Zeige alle Medikamentenverordnungen dieses Patienten mit Medikamentenname,
   PZN, Dosierung, StartDatum und EndDatum. Sortiere nach StartDatum absteigend.
   Hinweis: Die Verordnung ist über die Behandlung mit dem Patienten verbunden.
*/

-- Lösung: Die Verordnungen über BehandlungID dem Patienten und über MedikamentID dem Medikament zuordnen.
SELECT v.VerordnungID, m.Name AS Medikament, m.PZN,
       v.Dosierung, v.StartDatum, v.EndDatum
FROM dbo.Behandlungen AS b
JOIN dbo.Medikamentenverordnungen AS v ON v.BehandlungID = b.BehandlungID
JOIN dbo.Medikamente AS m ON m.MedikamentID = v.MedikamentID
WHERE b.PatientID = @PatientID
ORDER BY v.StartDatum DESC, v.VerordnungID DESC;



/* ============================================================
   Fortgeschritten – Zusammenfassen und gezielt auswählen
   ============================================================ */

/* Aufgabe 9: Letzter Aufenthalt
   Zeige den zuletzt begonnenen Aufenthalt dieses Patienten mit Stationsnamen,
   AufnahmeDatum, EntlassungsDatum und Status. Verwende TOP (1).
   Sortiere nach AufnahmeDatum absteigend und bei gleichem Datum nach
   AufenthaltID absteigend. Ohne Aufenthalt bleibt das Ergebnis leer.
*/

-- Lösung: TOP (1) mit absteigender Sortierung liefert genau den zuletzt begonnenen Aufenthalt.
SELECT TOP (1) a.AufenthaltID, s.Name AS Station,
       a.AufnahmeDatum, a.EntlassungsDatum, a.Status
FROM dbo.Aufenthalte AS a
JOIN dbo.Stationen AS s ON s.StationID = a.StationID
WHERE a.PatientID = @PatientID
ORDER BY a.AufnahmeDatum DESC, a.AufenthaltID DESC;



/* Aufgabe 10: Persönliche Übersicht
   Zeige in einer Ergebniszeile die PatientID, Vorname, Nachname sowie:
   - Anzahl seiner Aufenthalte,
   - Anzahl seiner Termine,
   - Anzahl seiner Behandlungen.
   Auch bei fehlenden Einträgen soll der Patient mit der Anzahl 0 erscheinen.
   Hinweis: Wenn alle drei Detailtabellen gleichzeitig verknüpft werden,
   können sich Zeilen vervielfachen. Zähle die Tabellen getrennt, zum Beispiel
   mit Unterabfragen, bevor du die Zahlen in einer Zeile zusammenführst.
*/

-- Lösung: Getrennte COUNT-Unterabfragen verhindern die Vervielfachung von Zeilen; ohne passende Einträge liefert COUNT(*) den Wert 0.
SELECT p.PatientID, p.Vorname, p.Nachname,
       -- Jede Detailtabelle unabhängig für diesen Patienten zählen.
       (SELECT COUNT(*) FROM dbo.Aufenthalte AS a
        WHERE a.PatientID = p.PatientID) AS AnzahlAufenthalte,
       (SELECT COUNT(*) FROM dbo.Termine AS t
        WHERE t.PatientID = p.PatientID) AS AnzahlTermine,
       (SELECT COUNT(*) FROM dbo.Behandlungen AS b
        WHERE b.PatientID = p.PatientID) AS AnzahlBehandlungen
FROM dbo.Patienten AS p
WHERE p.PatientID = @PatientID;


