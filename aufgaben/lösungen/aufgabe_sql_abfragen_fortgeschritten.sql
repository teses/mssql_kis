USE KrankenhausDB;
GO

/* Fortgeschritten – zählen, gruppieren und vergleichen – Aufgaben und Musterlösungen
   Grundlage: aufgabe_sql_abfragen.md, neu eingelesener Stand.
   Nur lesende Abfragen; leere Ergebnisse sind je nach Testdaten möglich.
*/

/* Aufgabe 1: Wie viele aktuell aktive Patienten befinden sich auf jeder Station?
   Lösung: Der Statusfilter bleibt in der JOIN-Bedingung, damit Stationen ohne aktive Fälle enthalten bleiben.
*/
SELECT s.StationID, s.Name AS Station,
       COUNT(DISTINCT a.PatientID) AS AnzahlAktivePatienten
FROM dbo.Stationen s
LEFT JOIN dbo.Aufenthalte a ON a.StationID = s.StationID AND a.Status = 'aktiv'
GROUP BY s.StationID, s.Name
ORDER BY s.StationID;
GO

/* Aufgabe 2: Wie viele unterschiedliche Patienten hatten insgesamt Aufenthalte auf jeder Station?
   Lösung: DISTINCT zählt jeden Patienten je Station nur einmal.
*/
SELECT s.StationID, s.Name AS Station,
       COUNT(DISTINCT a.PatientID) AS AnzahlUnterschiedlichePatienten
FROM dbo.Stationen s
LEFT JOIN dbo.Aufenthalte a ON a.StationID = s.StationID
GROUP BY s.StationID, s.Name
ORDER BY s.StationID;
GO

/* Aufgabe 3: Wie viele Aufenthalte gab es pro Station, einschließlich Stationen ohne Aufenthalte?
   Lösung: Die ID aus der rechten Tabelle zählen; COUNT(*) würde bei leeren Stationen fälschlich 1 liefern.
*/
SELECT s.StationID, s.Name AS Station, COUNT(a.AufenthaltID) AS AnzahlAufenthalte
FROM dbo.Stationen s
LEFT JOIN dbo.Aufenthalte a ON a.StationID = s.StationID
GROUP BY s.StationID, s.Name
ORDER BY s.StationID;
GO

/* Aufgabe 4: Wie lassen sich diese drei Stationsauswertungen nebeneinander in einer Abfrage anzeigen?
   Lösung: CASE zählt nur aktive Patienten; die beiden anderen Spalten berücksichtigen alle Aufenthalte.
*/
SELECT s.StationID, s.Name AS Station,
       COUNT(DISTINCT CASE WHEN a.Status = 'aktiv' THEN a.PatientID END) AS AnzahlAktivePatienten,
       COUNT(DISTINCT a.PatientID) AS AnzahlUnterschiedlichePatienten,
       COUNT(a.AufenthaltID) AS AnzahlAufenthalte
FROM dbo.Stationen s
LEFT JOIN dbo.Aufenthalte a ON a.StationID = s.StationID
GROUP BY s.StationID, s.Name
ORDER BY s.StationID;
GO

/* Aufgabe 5: Wie viele unterschiedliche Patienten wurden von jedem Arzt behandelt?
   Lösung: Wiederholte Behandlungen eines Patienten erhöhen seine Zählung je Arzt nicht.
*/
SELECT ar.ArztID, ar.Vorname, ar.Nachname,
       COUNT(DISTINCT b.PatientID) AS AnzahlPatienten
FROM dbo.Aerzte ar
LEFT JOIN dbo.Behandlungen b ON b.ArztID = ar.ArztID
GROUP BY ar.ArztID, ar.Vorname, ar.Nachname
ORDER BY AnzahlPatienten DESC, ar.ArztID;
GO

/* Aufgabe 6: Welche Patienten hatten mehr als drei Aufenthalte?
   Lösung: HAVING filtert nach dem Gruppieren auf mehr als drei Aufenthalte.
*/
SELECT p.PatientID, p.Vorname, p.Nachname, COUNT(a.AufenthaltID) AS AnzahlAufenthalte
FROM dbo.Patienten p
JOIN dbo.Aufenthalte a ON a.PatientID = p.PatientID
GROUP BY p.PatientID, p.Vorname, p.Nachname
HAVING COUNT(a.AufenthaltID) > 3
ORDER BY AnzahlAufenthalte DESC, p.PatientID;
GO

/* Aufgabe 7: Welche Ärzte haben mehr als 100 Behandlungen durchgeführt?
   Lösung: Nur Ärzte mit mehr als 100 gespeicherten Behandlungen ausgeben.
*/
SELECT ar.ArztID, ar.Vorname, ar.Nachname, COUNT(b.BehandlungID) AS AnzahlBehandlungen
FROM dbo.Aerzte ar
JOIN dbo.Behandlungen b ON b.ArztID = ar.ArztID
GROUP BY ar.ArztID, ar.Vorname, ar.Nachname
HAVING COUNT(b.BehandlungID) > 100
ORDER BY AnzahlBehandlungen DESC, ar.ArztID;
GO

/* Aufgabe 8: Welche Diagnosen wurden am häufigsten dokumentiert?
   Lösung: Nach ICDCode zusammenfassen, damit Katalogvarianten derselben Diagnose nicht getrennt zählen. Jede Behandlung zählt je ICD-Code einmal.
*/
SELECT d.ICDCode, COUNT(DISTINCT bd.BehandlungID) AS AnzahlBehandlungen
FROM dbo.Diagnosen d
JOIN dbo.Behandlungsdiagnosen bd ON bd.DiagnoseID = d.DiagnoseID
GROUP BY d.ICDCode
ORDER BY AnzahlBehandlungen DESC, d.ICDCode;
GO

/* Aufgabe 9: Welche Medikamente wurden am häufigsten verordnet?
   Lösung: Nach MedikamentID zählen: Packungsvarianten werden als einzelne Katalogartikel betrachtet.
*/
SELECT m.MedikamentID, m.Name, COUNT(v.VerordnungID) AS AnzahlVerordnungen
FROM dbo.Medikamente m
JOIN dbo.Medikamentenverordnungen v ON v.MedikamentID = m.MedikamentID
GROUP BY m.MedikamentID, m.Name
ORDER BY AnzahlVerordnungen DESC, m.MedikamentID;
GO

/* Aufgabe 10: Wie viele Termine wurden pro Monat abgesagt?
   Lösung: Jahr und Monat gemeinsam gruppieren, damit unterschiedliche Jahre getrennt bleiben.
*/
SELECT YEAR(TerminDatum) AS Jahr, MONTH(TerminDatum) AS Monat, COUNT(*) AS AnzahlAbgesagt
FROM dbo.Termine
WHERE Status = 'abgesagt'
GROUP BY YEAR(TerminDatum), MONTH(TerminDatum)
ORDER BY Jahr, Monat;
GO

/* Aufgabe 11: Wie lange dauern abgeschlossene Aufenthalte durchschnittlich pro Station?
   Lösung: Nur abgeschlossene Aufenthalte auswerten; CAST verhindert einen ganzzahligen Durchschnitt. Gezählt werden Kalendertage zwischen Aufnahme und Entlassung.
*/
SELECT s.StationID, s.Name AS Station,
       AVG(CAST(DATEDIFF(day, a.AufnahmeDatum, a.EntlassungsDatum) AS decimal(10,2))) AS DurchschnittTage
FROM dbo.Stationen s
LEFT JOIN dbo.Aufenthalte a ON a.StationID = s.StationID
    AND a.Status = 'abgeschlossen' AND a.EntlassungsDatum IS NOT NULL
GROUP BY s.StationID, s.Name
ORDER BY DurchschnittTage DESC, s.StationID;
GO

/* Aufgabe 12: Welche Behandlungen haben mehrere Diagnosen?
   Lösung: Mehrere DiagnoseIDs pro Behandlung zählen; dies sind Katalogeinträge, die auch denselben ICD-Code haben können.
*/
SELECT b.BehandlungID, b.PatientID, b.Datum, COUNT(bd.DiagnoseID) AS AnzahlDiagnosen
FROM dbo.Behandlungen b
JOIN dbo.Behandlungsdiagnosen bd ON bd.BehandlungID = b.BehandlungID
GROUP BY b.BehandlungID, b.PatientID, b.Datum
HAVING COUNT(bd.DiagnoseID) > 1
ORDER BY AnzahlDiagnosen DESC, b.BehandlungID;
GO

