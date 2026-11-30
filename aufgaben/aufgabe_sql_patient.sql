USE KrankenhausDB;
GO

/* ============================================================
   SQL-Übungsaufgaben: Einen Patienten kennenlernen

   Verwende für alle Aufgaben denselben Patienten. Die PatientID kannst
   du unten ändern. PatientID = 1 ist in den generierten Testdaten vorhanden.
   Schreibe deine Abfragen jeweils unter die Aufgabenstellung.
   Es sind keine Lösungen enthalten; alle Aufgaben lesen nur Daten.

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


/* Aufgabe 2: Aufenthalte
   Zeige alle Aufenthalte dieses Patienten, einschließlich AufnahmeDatum,
   EntlassungsDatum und Status. Sortiere nach AufnahmeDatum absteigend.
*/


/* Aufgabe 3: Termine
   Zeige alle Termine dieses Patienten, einschließlich TerminDatum und
   Status. Sortiere chronologisch nach TerminDatum.
*/


/* ============================================================
   Mittel – Zugehörige Informationen verbinden
   ============================================================ */

/* Aufgabe 4: Versicherung
   Zeige Vorname, Nachname und den Namen der Krankenkasse dieses Patienten.
*/


/* Aufgabe 5: Aktuelles Zimmer
   Zeige den Patienten mit seiner aktuellen ZimmerNr, dem Stationsnamen
   und dem Abteilungsnamen. Der Patient soll auch erscheinen, wenn ihm
   kein Zimmer zugeordnet ist. Verwende dafür LEFT JOIN.
   Hinweis: Die aktuelle Zimmerzuordnung steht in dbo.Patienten;
   frühere Zimmer sind im Schema nicht gespeichert.
*/


/* Aufgabe 6: Behandlungen und Ärzte
   Zeige alle Behandlungen dieses Patienten mit Datum, Beschreibung,
   Vor- und Nachname des behandelnden Arztes sowie dessen Abteilung.
   Sortiere nach Behandlungsdatum absteigend.
*/


/* Aufgabe 7: Diagnosen
   Welche Diagnosen wurden bei diesem Patienten dokumentiert?
   Zeige ICDCode und Bezeichnung. Jede Kombination aus ICDCode und
   Bezeichnung soll nur einmal erscheinen. Verwende DISTINCT.
*/


/* Aufgabe 8: Medikamente
   Zeige alle Medikamentenverordnungen dieses Patienten mit Medikamentenname,
   PZN, Dosierung, StartDatum und EndDatum. Sortiere nach StartDatum absteigend.
   Hinweis: Die Verordnung ist über die Behandlung mit dem Patienten verbunden.
*/


/* ============================================================
   Fortgeschritten – Zusammenfassen und gezielt auswählen
   ============================================================ */

/* Aufgabe 9: Letzter Aufenthalt
   Zeige den zuletzt begonnenen Aufenthalt dieses Patienten mit Stationsnamen,
   AufnahmeDatum, EntlassungsDatum und Status. Verwende TOP (1).
   Sortiere nach AufnahmeDatum absteigend und bei gleichem Datum nach
   AufenthaltID absteigend. Ohne Aufenthalt bleibt das Ergebnis leer.
*/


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

