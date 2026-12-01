USE KrankenhausDB;
GO

/* ============================================================
   WHERE: Aufgaben zum Filtern in MS SQL Server

   Zehn Aufgaben passend zu dql_where_beispiele.sql.
   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Alle Aufgaben verwenden genau eine Tabelle; JOINs sind nicht nötig.
   Verwende nur lesende SELECT-Abfragen.
   Musterlösungen stehen in dql_where_loesungen.sql.
   ============================================================ */


/* Aufgabe 1: Ärzte einer Abteilung
   Zeige ArztID, Vorname, Nachname und AbteilungID aus dbo.Aerzte.
   Berücksichtige nur Ärzte mit AbteilungID = 4.
   Sortiere nach Nachname, Vorname und ArztID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 2: Noch nicht durchgeführte Termine
   Zeige TerminID, PatientID, TerminDatum und Status aus dbo.Termine.
   Schließe alle Termine mit Status 'durchgeführt' aus.
   Geplante und abgesagte Termine sollen enthalten sein.
   Verwende den Vergleichsoperator <>.
   Sortiere nach TerminDatum und TerminID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 3: Einzelzimmer auf Etage 2
   Zeige ZimmerID, ZimmerNr, Etage und Zimmertyp aus dbo.Zimmer.
   Berücksichtige nur Einzelzimmer auf Etage 2.
   Verbinde die beiden Bedingungen mit AND.
   Sortiere nach ZimmerNr und ZimmerID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 4: Mehrbettzimmer auf Etage 3
   Zeige ZimmerID, ZimmerNr, Etage und Zimmertyp aus dbo.Zimmer.
   Gesucht sind Zweibettzimmer oder Dreibettzimmer auf Etage 3.
   Verwende AND, OR und passende Klammern.
   Die Einschränkung auf Etage 3 muss für beide Zimmertypen gelten.
   Sortiere nach ZimmerNr und ZimmerID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 5: Ärzte mehrerer Abteilungen
   Zeige ArztID, Vorname, Nachname und AbteilungID aus dbo.Aerzte.
   Berücksichtige nur die Abteilungen 2, 4 und 5.
   Verwende IN.
   Sortiere nach AbteilungID, Nachname, Vorname und ArztID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 6: Patienten nach Geburtszeitraum auswählen
   Zeige PatientID, Vorname, Nachname und Geburtsdatum aus dbo.Patienten.
   Gesucht sind Patienten, die vom 01.01.1980 bis zum 31.12.1999
   geboren wurden, jeweils einschließlich der beiden Grenzen.
   Verwende BETWEEN und Datumsliterale im Format YYYYMMDD.
   Sortiere nach Geburtsdatum und PatientID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 7: Verordnungen ohne Enddatum
   Zeige VerordnungID, BehandlungID, MedikamentID, StartDatum
   und EndDatum aus dbo.Medikamentenverordnungen.
   Berücksichtige nur Verordnungen, für die kein EndDatum gespeichert ist.
   Verwende IS NULL.
   Sortiere nach StartDatum und VerordnungID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 8: Patienten mit zugewiesenem Zimmer
   Zeige PatientID, Vorname, Nachname und ZimmerID aus dbo.Patienten.
   Berücksichtige nur Patienten mit einer gespeicherten ZimmerID.
   Verwende IS NOT NULL.
   Sortiere nach Nachname, Vorname und PatientID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 9: Medikamente nach Namensanfang suchen
   Zeige MedikamentID, Name und PZN aus dbo.Medikamente.
   Gesucht sind Medikamente, deren Name mit 'Ibuprofen' beginnt.
   Hinter dem Namensanfang dürfen beliebig viele Zeichen folgen.
   Verwende LIKE.
   Sortiere nach Name und MedikamentID aufsteigend.
*/

-- Eigene Lösung:



/* Aufgabe 10: Termine im Dezember 2026
   Zeige TerminID, PatientID, TerminDatum und Status aus dbo.Termine.
   Berücksichtige alle Termine vom 01.12.2026 bis zum 31.12.2026,
   einschließlich aller Uhrzeiten am letzten Tag.
   TerminDatum hat den Datentyp DATETIME2.
   Verwende eine eingeschlossene Untergrenze mit >= und
   den Beginn des Folgemonats als ausgeschlossene Obergrenze mit <.
   Sortiere nach TerminDatum und TerminID aufsteigend.
   Hinweis: Die Treffer hängen vom Zeitraum der vorhandenen Testdaten ab.
*/

-- Eigene Lösung:
