USE KrankenhausDB;
GO

/* Eigene Fragen – Aufgaben und Musterlösungen
   Grundlage: aufgabe_sql_abfragen.md, neu eingelesener Stand.
   Nur lesende Abfragen; leere Ergebnisse sind je nach Testdaten möglich.
*/

/* Aufgabe 1: Patienten mit Versicherung:
   Lösung: Patienten mit ihrem Versicherungsnamen verbinden.
*/
SELECT p.PatientID, p.Vorname, p.Nachname, v.Name AS Versicherung
FROM dbo.Patienten p
JOIN dbo.Versicherungen v ON v.VersicherungID = p.VersicherungID
ORDER BY p.Nachname, p.Vorname;
GO

/* Aufgabe 2: Patienten und ihre Aufenthaltsstation
   Lösung: Eine Zeile pro Aufenthalt; wiederholte Aufenthalte bleiben sichtbar.
*/
SELECT p.PatientID, p.Vorname, p.Nachname, a.AufenthaltID,
       s.Name AS Station, a.AufnahmeDatum, a.EntlassungsDatum, a.Status
FROM dbo.Patienten p
JOIN dbo.Aufenthalte a ON a.PatientID = p.PatientID
JOIN dbo.Stationen s ON s.StationID = a.StationID
ORDER BY p.PatientID, a.AufnahmeDatum;
GO

/* Aufgabe 3: Welche Ärzte arbeiten in welcher Abteilung?
   Lösung: Die Abteilung des Arztes über den Fremdschlüssel zuordnen.
*/
SELECT ar.ArztID, ar.Vorname, ar.Nachname, ab.Name AS Abteilung
FROM dbo.Aerzte ar
JOIN dbo.Abteilungen ab ON ab.AbteilungID = ar.AbteilungID
ORDER BY ab.Name, ar.Nachname;
GO

/* Aufgabe 4: Welche Patienten wurden von welchem Arzt behandelt?
   Lösung: Jede tatsächlich gespeicherte Behandlung anzeigen; Termine sind keine Behandlungen.
*/
SELECT b.BehandlungID, b.Datum, p.PatientID,
       p.Vorname AS PatientVorname, p.Nachname AS PatientNachname,
       ar.ArztID, ar.Vorname AS ArztVorname, ar.Nachname AS ArztNachname
FROM dbo.Behandlungen b
JOIN dbo.Patienten p ON p.PatientID = b.PatientID
JOIN dbo.Aerzte ar ON ar.ArztID = b.ArztID
ORDER BY b.Datum DESC;
GO

/* Aufgabe 5: Welche Medikamente wurden verordnet?
   Lösung: Die Medikamentenliste ohne doppelte Einträge anzeigen; EXISTS prüft, ob mindestens eine Verordnung existiert.
*/
SELECT m.MedikamentID, m.Name, m.PZN
FROM dbo.Medikamente m
WHERE EXISTS (SELECT 1 FROM dbo.Medikamentenverordnungen v
              WHERE v.MedikamentID = m.MedikamentID)
ORDER BY m.Name;
GO

/* Aufgabe 6: Wie viele Patienten pro Station?
   Lösung: Hier sind unterschiedliche Patienten über alle Aufenthalte gemeint. Ein Patient zählt je Station nur einmal.
*/
SELECT s.StationID, s.Name AS Station,
       COUNT(DISTINCT a.PatientID) AS AnzahlUnterschiedlichePatienten
FROM dbo.Stationen s
LEFT JOIN dbo.Aufenthalte a ON a.StationID = s.StationID
GROUP BY s.StationID, s.Name
ORDER BY s.StationID;
GO

/* Aufgabe 7: Patienten mit mehr als 3 Aufenthalten
   Lösung: HAVING filtert nach dem Gruppieren auf mehr als drei Aufenthalte.
*/
SELECT p.PatientID, p.Vorname, p.Nachname, COUNT(a.AufenthaltID) AS AnzahlAufenthalte
FROM dbo.Patienten p
JOIN dbo.Aufenthalte a ON a.PatientID = p.PatientID
GROUP BY p.PatientID, p.Vorname, p.Nachname
HAVING COUNT(a.AufenthaltID) > 3
ORDER BY AnzahlAufenthalte DESC, p.PatientID;
GO

