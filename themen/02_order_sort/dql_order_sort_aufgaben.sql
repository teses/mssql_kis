USE KrankenhausDB;
GO

/* ============================================================
   ORDER BY: Aufgaben zum Sortieren in MS SQL Server

   Zehn Aufgaben passend zu dql_order_sort_beispiele.sql.
   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Alle Aufgaben verwenden genau eine Tabelle; JOINs sind nicht nötig.
   Verwende nur lesende SELECT-Abfragen.
   Musterlösungen stehen in dql_order_sort_loesungen.sql.
   ============================================================ */


/* Aufgabe 1: Medikamente alphabetisch sortieren
   Zeige MedikamentID und Name aus dbo.Medikamente.
   Sortiere nach Name aufsteigend.
   Bei gleichem Namen soll MedikamentID aufsteigend entscheiden.
*/

-- Eigene Lösung:



/* Aufgabe 2: Neueste Behandlungen zuerst
   Zeige BehandlungID, PatientID, Beschreibung und Datum
   aus dbo.Behandlungen.
   Sortiere nach Datum absteigend.
   Bei gleichem Datum soll BehandlungID aufsteigend entscheiden.
*/

-- Eigene Lösung:



/* Aufgabe 3: Ärzte nach Nachname und Vorname sortieren
   Zeige ArztID, Nachname und Vorname aus dbo.Aerzte.
   Sortiere zuerst nach Nachname, dann nach Vorname aufsteigend.
   Bei gleichen vollständigen Namen soll ArztID aufsteigend entscheiden.
*/

-- Eigene Lösung:



/* Aufgabe 4: Aufnahmen innerhalb jeder Station sortieren
   Zeige AufenthaltID, StationID, PatientID und AufnahmeDatum
   aus dbo.Aufenthalte.
   Sortiere nach StationID aufsteigend.
   Innerhalb jeder Station soll das neueste AufnahmeDatum zuerst stehen.
   Bei gleicher Station und gleichem Datum gilt AufenthaltID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 5: Durchgeführte Termine filtern und sortieren
   Zeige TerminID, PatientID, TerminDatum und Status aus dbo.Termine.
   Berücksichtige nur Termine mit Status 'durchgeführt'.
   Sortiere nach TerminDatum absteigend.
   Bei gleichem Datum soll TerminID absteigend entscheiden.
*/

-- Eigene Lösung:



/* Aufgabe 6: NULL bei der Standardsortierung
   Zeige PersonalID, Nachname, Vorname und Qualifikation
   aus dbo.Pflegepersonal.
   Sortiere nach Qualifikation aufsteigend.
   Bei gleicher Qualifikation sortiere nach Nachname, Vorname
   und PersonalID, jeweils aufsteigend.
   Zusatzfrage: Wo stehen NULL-Werte bei ASC und bei DESC?
*/

-- Eigene Lösung:



/* Aufgabe 7: Fehlende Qualifikationen ans Ende setzen
   Zeige PersonalID, Nachname, Vorname und Qualifikation
   aus dbo.Pflegepersonal.
   Sortiere vorhandene Qualifikationen alphabetisch aufsteigend.
   Zeilen mit Qualifikation IS NULL sollen am Ende stehen.
   Bei gleicher Qualifikation sortiere nach Nachname, Vorname
   und PersonalID, jeweils aufsteigend.
   Verwende CASE in ORDER BY.
*/

-- Eigene Lösung:



/* Aufgabe 8: Eine eigene Reihenfolge für Schichten
   Zeige EinsatzID, PflegekraftID, Datum und Schicht
   aus dbo.Stationseinsatz.
   Sortiere in dieser Reihenfolge: Frühdienst, Spätdienst, Nachtdienst.
   Andere Schichtwerte sollen danach folgen.
   Innerhalb einer Schicht soll das neueste Datum zuerst stehen.
   Bei gleicher Schicht und gleichem Datum gilt EinsatzID aufsteigend.
   Verwende CASE in ORDER BY.
*/

-- Eigene Lösung:



/* Aufgabe 9: Nach einem berechneten Geburtsjahr sortieren
   Zeige PatientID, Nachname und Vorname aus dbo.Patienten.
   Berechne zusätzlich mit YEAR(Geburtsdatum) das Geburtsjahr
   und nenne die Ausgabespalte Geburtsjahr.
   Sortiere über diesen Alias nach Geburtsjahr aufsteigend.
   Innerhalb eines Jahrgangs sortiere nach Nachname, Vorname
   und PatientID, jeweils aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 10: Die fünf frühesten geplanten Termine auswählen
   Zeige TerminID, PatientID, TerminDatum und Status aus dbo.Termine.
   Berücksichtige nur Termine mit Status 'geplant'.
   Gib mit TOP höchstens fünf Termine aus.
   Die frühesten Termine sollen zuerst stehen.
   Bei gleichem Datum soll TerminID aufsteigend entscheiden.
   Ein Filter auf das heutige Datum ist nicht erforderlich.
*/

-- Eigene Lösung:
