USE KrankenhausDB;
GO

/* ============================================================
   Views in MS SQL Server: Aufgaben

   Schreibe deine View-Definition und die Abfrage darunter jeweils
   unter die passende Aufgabe.
   Die Beispiele stehen in dql_views_beispiele.sql.
   Verwende die vorgegebenen View-Namen mit dem Präfix vw_Aufgabe_.

   Verwende für Aufgaben 1 bis 6 CREATE OR ALTER VIEW, für Aufgabe 7 ALTER VIEW.
   Stelle jede View-Definition in einen eigenen Batch mit GO davor und danach.
   Sortiere beim Abfragen der View mit ORDER BY.
   Aufgabe 7 setzt die View aus Aufgabe 1 voraus.
   ============================================================ */


/* Aufgabe 1: Eine Patienten-View anlegen
   Erstelle dbo.vw_Aufgabe_Patienten mit den Spalten
   PatientID, Vorname, Nachname und Geburtsdatum aus Patienten.
   Frage anschließend alle vier Spalten der View ab.
   Sortiere nach Nachname, Vorname und PatientID aufsteigend.
   Hinweis: Eine einfache SELECT-Abfrage bildet die View-Definition.
*/

-- Eigene Lösung:



/* Aufgabe 2: Eine View für geplante Termine
   Erstelle dbo.vw_Aufgabe_GeplanteTermine mit den Spalten
   TerminID, PatientID, ArztID, TerminDatum und Status aus Termine.
   Die View soll nur Termine mit Status 'geplant' enthalten.
   Frage anschließend alle fünf Spalten der View ab.
   Sortiere nach TerminDatum und TerminID aufsteigend.
   Hinweis: WHERE gehört hier bereits in die View-Definition.
*/

-- Eigene Lösung:



/* Aufgabe 3: Ärzte mit Abteilungsnamen
   Erstelle dbo.vw_Aufgabe_ArztAbteilungen aus Aerzte und Abteilungen.
   Verwende einen INNER JOIN über AbteilungID.
   Die View soll ArztID, Vorname, Nachname, AbteilungID und den
   Abteilungsnamen als Abteilung bereitstellen.
   Frage anschließend alle fünf Spalten der View ab.
   Sortiere nach Abteilung, Nachname, Vorname und ArztID aufsteigend.
   Hinweis: Tabellenaliase machen die Herkunft der Spalten eindeutig.
*/

-- Eigene Lösung:



/* Aufgabe 4: Alle Patienten mit Zimmer und Station
   Erstelle dbo.vw_Aufgabe_PatientenZimmer aus Patienten, Zimmer und Stationen.
   Erhalte mit zwei LEFT JOINs auch Patienten ohne Zimmerzuweisung.
   Die View soll PatientID, Vorname, Nachname, ZimmerNr und den
   Stationsnamen als Station enthalten.
   Frage anschließend alle fünf Spalten der View ab.
   Sortiere nach PatientID aufsteigend.
   Hinweis: Der Weg führt über Patienten.ZimmerID und Zimmer.StationID.
*/

-- Eigene Lösung:



/* Aufgabe 5: Behandlungszahlen je Arzt
   Erstelle dbo.vw_Aufgabe_Behandlungszahlen aus Aerzte und Behandlungen.
   Die View soll ArztID, Vorname, Nachname und die Anzahl der Behandlungen
   als AnzahlBehandlungen enthalten.
   Ärzte ohne Behandlung sollen mit der Anzahl 0 erscheinen.
   Frage anschließend alle vier Spalten der View ab.
   Sortiere nach AnzahlBehandlungen absteigend und ArztID aufsteigend.
   Hinweis: LEFT JOIN, COUNT(BehandlungID) und GROUP BY verwenden.
*/

-- Eigene Lösung:



/* Aufgabe 6: Aufenthaltsdauer als berechnete View-Spalte
   Erstelle dbo.vw_Aufgabe_Aufenthaltsdauer mit AufenthaltID, PatientID,
   StationID, AufnahmeDatum, EntlassungsDatum und Aufenthaltstage.
   Berücksichtige nur Aufenthalte mit Status 'abgeschlossen'
   und vorhandenem Entlassungsdatum.
   Berechne Aufenthaltstage mit DATEDIFF in Tagen.
   Aufnahme und Entlassung am selben Tag ergeben 0 Tage.
   Frage anschließend alle sechs Spalten der View ab, aber nur für
   Aufenthalte mit mindestens zehn Tagen Dauer.
   Sortiere nach Aufenthaltstage absteigend und AufenthaltID aufsteigend.
   Hinweis: Der Filter auf Aufenthaltstage steht in der äußeren SELECT-Abfrage.
*/

-- Eigene Lösung:



/* Aufgabe 7: Die Patienten-View erweitern
   Erweitere dbo.vw_Aufgabe_Patienten aus Aufgabe 1 mit ALTER VIEW
   um die Spalte ZimmerID aus Patienten.
   Die bisherigen vier Spalten sollen weiter enthalten sein.
   Frage anschließend alle fünf Spalten der geänderten View ab.
   Sortiere nach PatientID aufsteigend.
   Hinweis: Gib bei ALTER VIEW die vollständige SELECT-Definition neu an.
*/

-- Eigene Lösung:
