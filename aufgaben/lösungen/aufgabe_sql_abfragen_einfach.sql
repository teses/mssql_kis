USE KrankenhausDB;
GO

/* Einfach – einzelne Tabellen und Filter – Aufgaben und Musterlösungen
   Grundlage: aufgabe_sql_abfragen.md, neu eingelesener Stand.
   Nur lesende Abfragen; leere Ergebnisse sind je nach Testdaten möglich.
*/

/* Aufgabe 1: Welche Patienten haben aktuell kein Zimmer?
   Lösung: IS NULL findet Patienten ohne aktuelle Zimmerzuordnung.
*/
SELECT PatientID, Vorname, Nachname
FROM dbo.Patienten
WHERE ZimmerID IS NULL;
GO

/* Aufgabe 2: Welche Aufenthalte sind noch aktiv?
   Lösung: Der Status kennzeichnet aktive Aufenthalte.
*/
SELECT * FROM dbo.Aufenthalte WHERE Status = 'aktiv';
GO

/* Aufgabe 3: Welche Termine wurden abgesagt?
   Lösung: Abgesagte Termine über den Status auswählen.
*/
SELECT * FROM dbo.Termine WHERE Status = 'abgesagt';
GO

/* Aufgabe 4: Welche Termine liegen in der Zukunft?
   Lösung: GETDATE() verwendet den Ausführungszeitpunkt auf dem SQL Server.
*/
SELECT *
FROM dbo.Termine
WHERE TerminDatum > GETDATE()
ORDER BY TerminDatum;
GO

/* Aufgabe 5: Welche Pflegekräfte haben keine Qualifikation eingetragen?
   Lösung: NULL und auch leere oder nur aus Leerzeichen bestehende Qualifikationen berücksichtigen.
*/
SELECT PersonalID, Vorname, Nachname, Qualifikation
FROM dbo.Pflegepersonal
WHERE Qualifikation IS NULL OR LTRIM(RTRIM(Qualifikation)) = '';
GO

/* Aufgabe 6: Welche Zimmer sind Einzelzimmer?
   Lösung: Nach dem gespeicherten Zimmertyp filtern.
*/
SELECT * FROM dbo.Zimmer WHERE Zimmertyp = 'Einzelzimmer';
GO

/* Aufgabe 7: Welche Medikamentenverordnungen haben kein Enddatum?
   Lösung: Ein fehlendes Enddatum erkennen; das bedeutet allein noch nicht, dass der Beginn bereits erreicht ist.
*/
SELECT * FROM dbo.Medikamentenverordnungen WHERE EndDatum IS NULL;
GO

