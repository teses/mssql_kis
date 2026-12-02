USE KrankenhausDB;
GO

/* ============================================================
   JOINs in MS SQL Server: Aufgaben

   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Verwende nur SELECT-Abfragen und die vorgegebenen JOIN-Arten.
   Die Beispiele stehen in dql_joins_beispiele.sql.
   Abfragen nach fehlenden Zuordnungen können je nach Testdaten leer bleiben.
   ============================================================ */


/* Aufgabe 1: Ärzte mit Abteilungsnamen
   Verbinde Aerzte und Abteilungen mit einem INNER JOIN.
   Zeige ArztID, Vorname, Nachname und den Abteilungsnamen als Abteilung.
   Sortiere nach Abteilung, Nachname, Vorname und ArztID aufsteigend.
   Hinweis: Verknüpfe die Tabellen über AbteilungID.
*/

-- Eigene Lösung:



/* Aufgabe 2: Alle Patienten mit Zimmer und Station
   Zeige alle Patienten, auch solche ohne Zimmerzuweisung.
   Gib PatientID, Vorname, Nachname, ZimmerNr und den Stationsnamen
   als Station aus.
   Verbinde Patienten, Zimmer und Stationen mit zwei LEFT JOINs.
   Sortiere nach PatientID aufsteigend.
   Hinweis: Patienten.ZimmerID führt zu Zimmer; Zimmer.StationID führt
   zu Stationen. Auch die zweite Verknüpfung muss fehlende Partner erhalten.
*/

-- Eigene Lösung:



/* Aufgabe 3: Alle Zimmer mit zugeordneten Patienten
   Schreibe Patienten links und Zimmer rechts von einem RIGHT JOIN.
   Zeige alle Zimmer, auch wenn ihnen kein Patient zugeordnet ist.
   Gib ZimmerID, ZimmerNr, PatientID, Vorname und Nachname aus.
   Ein Zimmer mit mehreren Patienten darf mehrfach erscheinen.
   Sortiere nach ZimmerID und PatientID aufsteigend.
   Hinweis: Verknüpfe die Tabellen über ZimmerID.
*/

-- Eigene Lösung:



/* Aufgabe 4: Vollständige Übersicht der Patienten und Zimmer
   Verbinde Patienten und Zimmer mit einem FULL OUTER JOIN.
   Zeige passende Zuordnungen, Patienten ohne Zimmer und Zimmer ohne Patienten.
   Gib PatientID, Vorname, Nachname, ZimmerID und ZimmerNr aus.
   Sortiere nach PatientID und ZimmerID aufsteigend.
   Hinweis: Fehlende Partner erscheinen mit NULL in ihren Ausgabespalten.
*/

-- Eigene Lösung:



/* Aufgabe 5: Ärzte ohne gespeicherte Behandlung
   Ermittle alle Ärzte, denen keine Behandlung zugeordnet ist.
   Verwende einen LEFT JOIN zwischen Aerzte und Behandlungen.
   Gib ArztID, Vorname und Nachname aus.
   Sortiere nach Nachname, Vorname und ArztID aufsteigend.
   Hinweis: Prüfe nach dem JOIN die BehandlungID mit IS NULL.
*/

-- Eigene Lösung:



/* Aufgabe 6: Diagnosen der Behandlungen
   Verbinde Behandlungen, Behandlungsdiagnosen und Diagnosen
   mit zwei INNER JOINs.
   Gib BehandlungID, Datum, ICDCode und die Bezeichnung als Diagnose aus.
   Erzeuge eine Ergebniszeile je Behandlung-Diagnose-Zuordnung.
   Behandlungen ohne Diagnosezuordnung sollen nicht erscheinen.
   Sortiere nach BehandlungID und DiagnoseID aufsteigend.
   Hinweis: Der Weg zwischen Behandlung und Diagnose führt über
   die Zuordnungstabelle Behandlungsdiagnosen.
*/

-- Eigene Lösung:



/* Aufgabe 7: Anzahl der Ärzte je Abteilung
   Zeige alle Abteilungen mit AbteilungID und dem Namen als Abteilung.
   Ergänze die Anzahl zugeordneter Ärzte als AnzahlAerzte.
   Abteilungen ohne Ärzte sollen mit der Anzahl 0 erscheinen.
   Verwende LEFT JOIN und GROUP BY.
   Sortiere nach AnzahlAerzte absteigend und AbteilungID aufsteigend.
   Hinweis: Zähle ArztID statt COUNT(*) und gruppiere nach
   AbteilungID und dem Abteilungsnamen.
*/

-- Eigene Lösung:
