USE KrankenhausDB;
GO

/* ============================================================
   Datumsfunktionen in MS SQL Server: Aufgaben

   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Verwende nur SELECT-Abfragen. JOINs sind nicht erforderlich.
   Die Beispiele stehen in dql_datumsfunktionen_beispiele.sql.
   Zeitabhängige Filter können bei älteren Testdaten leer bleiben.
   ============================================================ */


/* Aufgabe 1: Patienten mit Geburtstag im aktuellen Monat
   Zeige PatientID, Vorname, Nachname und Geburtsdatum aller Patienten,
   deren Geburtsmonat dem aktuellen Monat entspricht.
   Sortiere nach dem Tag des Geburtstags aufsteigend.
   Hinweis: MONTH, DAY und GETDATE.
*/

-- Eigene Lösung:



/* Aufgabe 2: Patienten nach Geburtsjahr filtern
   Zeige Vorname, Nachname, Geburtsdatum und das Geburtsjahr
   aller Patienten, die vor 1980 geboren wurden.
   Benenne die berechnete Spalte Geburtsjahr.
   Sortiere nach Geburtsdatum aufsteigend.
   Hinweis: YEAR.
*/

-- Eigene Lösung:



/* Aufgabe 3: Aufenthalte von mindestens zehn Tagen
   Berücksichtige nur Aufenthalte mit einem Entlassungsdatum.
   Zeige AufenthaltID, PatientID, AufnahmeDatum, EntlassungsDatum
   und die Dauer in Tagen als Aufenthaltstage.
   Zeige nur Aufenthalte mit mindestens zehn Tagen Dauer.
   Sortiere nach Aufenthaltstage absteigend.
   Hinweis: DATEDIFF und IS NOT NULL.
*/

-- Eigene Lösung:



/* Aufgabe 4: Bisherige Dauer aktiver Aufenthalte
   Zeige AufenthaltID, PatientID, AufnahmeDatum und die bisherige
   Dauer in Tagen als BisherigeTage für Aufenthalte mit Status 'aktiv'
   und ohne Entlassungsdatum.
   Berechne die Dauer vom Aufnahmedatum bis zum heutigen Datum.
   Sortiere nach BisherigeTage absteigend.
   Hinweis: DATEDIFF, CAST(GETDATE() AS DATE) und IS NULL.
*/

-- Eigene Lösung:



/* Aufgabe 5: Geplante Termine der kommenden 30 Tage
   Zeige TerminID, PatientID, TerminDatum und Status.
   Berücksichtige nur Termine mit Status 'geplant' ab jetzt bis
   in 30 Tagen; die obere Grenze soll ausgeschlossen sein.
   Sortiere nach TerminDatum aufsteigend.
   Hinweis: GETDATE und DATEADD.
*/

-- Eigene Lösung:



/* Aufgabe 6: Termine am Vormittag
   Zeige TerminID, PatientID und TerminDatum aller Termine,
   deren Uhrzeit vor 12:00 Uhr liegt.
   Gib zusätzlich die Stunde als TerminStunde aus.
   Sortiere nach TerminDatum aufsteigend.
   Hinweis: DATEPART mit HOUR.
*/

-- Eigene Lösung:
