USE KrankenhausDB;
GO

/* ============================================================
   Subselects in MS SQL Server: Aufgaben

   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Verwende nur SELECT-Abfragen und die vorgegebene Form des Subselects.
   JOINs sind für diese Aufgaben nicht erforderlich.
   Die Beispiele stehen in dql_subselects_beispiele.sql.
   Abfragen nach fehlenden Zuordnungen oder mit Mindestanzahlen
   können je nach Testdaten leer bleiben.

   Gliederung nach den drei Arten:
   1. Single Row Subselect: Ein einzelner Vergleichswert (Aufgabe 1).
   2. Multiple Row Subselect: Eine Wertemenge mit IN, ANY, ALL
      und ergänzend NOT IN (Aufgaben 2 bis 5).
   3. Correlated Subselect: Bezug auf die äußere Abfrage (Aufgaben 6 bis 8).
   Ergänzung: Ein Subselect als Tabelle in FROM (Aufgabe 9).
   ============================================================ */


/* ============================================================
   1. Single Row Subselect - ein einzelner Vergleichswert
   ============================================================ */


/* Aufgabe 1: Die jüngsten Patienten
   Ermittle das späteste Geburtsdatum mit einem skalaren Subselect.
   Zeige alle Patienten mit diesem Geburtsdatum.
   Gib PatientID, Vorname, Nachname und Geburtsdatum aus.
   Sortiere nach PatientID aufsteigend.
   Hinweis: Vergleiche Geburtsdatum in WHERE mit SELECT MAX(...).
*/

-- Eigene Lösung:



/* ============================================================
   2. Multiple Row Subselect - eine Menge von Vergleichswerten
   ============================================================ */


/* Aufgabe 2: Ärzte mit geplanten Terminen
   Zeige alle Ärzte mit mindestens einem Termin mit Status 'geplant'.
   Verwende IN mit einem Subselect auf Termine.
   Gib ArztID, Vorname und Nachname aus; jeder Arzt soll nur einmal erscheinen.
   Sortiere nach Nachname, Vorname und ArztID aufsteigend.
   Hinweis: Der Subselect liefert die ArztIDs der geplanten Termine.
*/

-- Eigene Lösung:


  

/* Aufgabe 5: Zimmer ohne zugeordnete Patienten
   Ermittle mit NOT IN alle Zimmer, denen kein Patient zugeordnet ist.
   Gib ZimmerID, ZimmerNr und Zimmertyp aus.
   Sortiere nach ZimmerNr und ZimmerID aufsteigend.
   Hinweis: Der Subselect liest ZimmerID aus Patienten.
   Schließe dort NULL aus, damit NOT IN korrekt auf fehlende Zuordnungen prüft.
*/

-- Eigene Lösung:



/* ============================================================
   3. Correlated Subselect - Bezug auf die äußere Abfrage
   ============================================================ */


/* Aufgabe 6: Medikamente mit mindestens einer Verordnung
   Zeige alle Medikamente, zu denen mindestens eine Medikamentenverordnung besteht.
   Verwende EXISTS mit einem korrelierten Subselect.
   Gib MedikamentID und Name aus; jedes Medikament soll nur einmal erscheinen.
   Sortiere nach Name und MedikamentID aufsteigend.
   Hinweis: Verknüpfe im Subselect die MedikamentID der Verordnung
   mit der MedikamentID der äußeren Medikamentenzeile.
*/

-- Eigene Lösung:



/* Aufgabe 7: Patienten ohne gespeicherte Behandlung
   Zeige alle Patienten, für die keine Behandlung gespeichert ist.
   Verwende NOT EXISTS mit einem korrelierten Subselect.
   Gib PatientID, Vorname und Nachname aus.
   Sortiere nach PatientID aufsteigend.
   Hinweis: Prüfe in Behandlungen auf dieselbe PatientID wie außen.
*/

-- Eigene Lösung:



/* Aufgabe 8: Behandlungszahlen je Arzt
   Zeige alle Ärzte mit ArztID, Vorname und Nachname.
   Ergänze AnzahlBehandlungen mithilfe eines korrelierten Subselects
   in der SELECT-Liste.
   Ärzte ohne Behandlung sollen mit der Anzahl 0 erscheinen.
   Sortiere nach AnzahlBehandlungen absteigend und ArztID aufsteigend.
   Hinweis: COUNT(*) in Behandlungen; ordne über die äußere ArztID zu.
*/

-- Eigene Lösung:



/* ============================================================
   Ergänzung: Ein Subselect als Tabelle in FROM
   ============================================================ */


/* Aufgabe 9: Patienten mit mindestens drei geplanten Terminen
   Erzeuge in FROM mit einem Subselect eine abgeleitete Tabelle.
   Diese soll je PatientID die Anzahl der Termine mit Status 'geplant'
   als AnzahlGeplanteTermine enthalten.
   Zeige außen PatientID und AnzahlGeplanteTermine.
   Behalte mithilfe von WHERE nur Patienten mit mindestens drei geplanten Terminen.
   Sortiere nach AnzahlGeplanteTermine absteigend und PatientID aufsteigend.
   Hinweis: Innen WHERE, GROUP BY und COUNT(*); außen den Alias der
   abgeleiteten Tabelle verwenden.
*/

-- Eigene Lösung:
