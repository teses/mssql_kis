USE KrankenhausDB;
GO

/* Mittel – Tabellen verbinden – Aufgaben und Musterlösungen
   Grundlage: aufgabe_sql_abfragen.md, neu eingelesener Stand.
   Nur lesende Abfragen; leere Ergebnisse sind je nach Testdaten möglich.
*/

/* Aufgabe 1: Welche Patienten sind bei welcher Krankenkasse versichert?
   Lösung: Patienten mit ihrem Versicherungsnamen verbinden.
*/
SELECT p.PatientID, p.Vorname, p.Nachname, v.Name AS Versicherung
FROM dbo.Patienten p
JOIN dbo.Versicherungen v ON v.VersicherungID = p.VersicherungID
ORDER BY p.Nachname, p.Vorname;
GO

/* Aufgabe 2: Auf welchen Stationen hatten die Patienten ihre Aufenthalte?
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

/* Aufgabe 6: Welche Zimmer gehören zu welcher Station und Abteilung?
   Lösung: Den Weg Zimmer -> Station -> Abteilung verfolgen.
*/
SELECT z.ZimmerID, z.ZimmerNr, z.Zimmertyp, s.Name AS Station, ab.Name AS Abteilung
FROM dbo.Zimmer z
JOIN dbo.Stationen s ON s.StationID = z.StationID
JOIN dbo.Abteilungen ab ON ab.AbteilungID = s.AbteilungID
ORDER BY ab.Name, s.Name, z.ZimmerNr;
GO

/* Aufgabe 7: Welche Ärzte haben Termine mit welchen Patienten?
   Lösung: Termine mit Arzt- und Patientennamen anzeigen, auch abgesagte Termine.
*/
SELECT t.TerminID, t.TerminDatum, t.Status,
       ar.Vorname AS ArztVorname, ar.Nachname AS ArztNachname,
       p.Vorname AS PatientVorname, p.Nachname AS PatientNachname
FROM dbo.Termine t
JOIN dbo.Aerzte ar ON ar.ArztID = t.ArztID
JOIN dbo.Patienten p ON p.PatientID = t.PatientID
ORDER BY t.TerminDatum;
GO

/* Aufgabe 8: Welche Diagnosen wurden bei welchen Patienten dokumentiert?
   Lösung: DISTINCT zeigt jede Patient-Diagnose-Zuordnung nur einmal, unabhängig von wiederholten Behandlungen.
*/
SELECT DISTINCT p.PatientID, p.Vorname, p.Nachname,
       d.DiagnoseID, d.Bezeichnung, d.ICDCode
FROM dbo.Patienten p
JOIN dbo.Behandlungen b ON b.PatientID = p.PatientID
JOIN dbo.Behandlungsdiagnosen bd ON bd.BehandlungID = b.BehandlungID
JOIN dbo.Diagnosen d ON d.DiagnoseID = bd.DiagnoseID
ORDER BY p.PatientID, d.ICDCode;
GO

/* Aufgabe 9: Welche Medikamente wurden welchem Patienten verordnet?
   Lösung: Verordnungen über die Behandlung dem Patienten zuordnen.
*/
SELECT p.PatientID, p.Vorname, p.Nachname, m.Name AS Medikament,
       v.VerordnungID, v.Dosierung, v.StartDatum, v.EndDatum
FROM dbo.Patienten p
JOIN dbo.Behandlungen b ON b.PatientID = p.PatientID
JOIN dbo.Medikamentenverordnungen v ON v.BehandlungID = b.BehandlungID
JOIN dbo.Medikamente m ON m.MedikamentID = v.MedikamentID
ORDER BY p.PatientID, v.StartDatum;
GO

/* Aufgabe 10: Welche Pflegekräfte arbeiten an welchem Tag auf welcher Station?
   Lösung: Pflegekraft und Station zum jeweiligen Einsatz anzeigen.
*/
SELECT pp.PersonalID, pp.Vorname, pp.Nachname,
       se.Datum, se.Schicht, s.Name AS Station
FROM dbo.Stationseinsatz se
JOIN dbo.Pflegepersonal pp ON pp.PersonalID = se.PflegekraftID
JOIN dbo.Stationen s ON s.StationID = se.StationID
ORDER BY se.Datum DESC, s.Name, pp.Nachname;
GO

/* Aufgabe 11: Welche Patienten haben bisher keine Behandlung erhalten?
   Lösung: NOT EXISTS findet Patienten, für die keine Behandlung gespeichert ist.
*/
SELECT p.PatientID, p.Vorname, p.Nachname
FROM dbo.Patienten p
WHERE NOT EXISTS (SELECT 1 FROM dbo.Behandlungen b WHERE b.PatientID = p.PatientID);
GO

/* Aufgabe 12: Welche Medikamente wurden noch nie verordnet?
   Lösung: Nicht verordnete Medikamente über NOT EXISTS finden.
*/
SELECT m.MedikamentID, m.Name, m.PZN
FROM dbo.Medikamente m
WHERE NOT EXISTS (SELECT 1 FROM dbo.Medikamentenverordnungen v
                  WHERE v.MedikamentID = m.MedikamentID);
GO

