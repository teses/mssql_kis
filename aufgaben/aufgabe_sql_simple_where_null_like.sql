USE KrankenhausDB;
GO

/* ============================================================
   SQL-Übungsaufgaben: Datensätze auswählen: WHERE, NULL und LIKE

   Ziel: Tabellen kennenlernen, Spalten auswählen, filtern und sortieren.
   Schreibe deine Lösung jeweils unter die passende Aufgabe.
   Alle Aufgaben verwenden genau eine Tabelle; JOINs sind nicht nötig.
   Daten nur lesen: keine INSERT-, UPDATE- oder DELETE-Anweisungen.

   Die Tabellennamen entsprechen dem DDL der KrankenhausDB.
   ============================================================ */

/* ============================================================
   2. Datensätze auswählen: WHERE, NULL und LIKE
   ============================================================ */

/* Aufgabe 16: Ärzte einer Abteilung
   Zeige ArztID, Vorname und Nachname aller Ärzte mit AbteilungID = 2.
*/


/* Aufgabe 17: Aktive Aufenthalte
   Zeige alle Aufenthalte mit dem Status 'aktiv'.
*/


/* Aufgabe 18: Patienten mit Zimmer
   Zeige PatientID, Vorname, Nachname und ZimmerID aller Patienten,
   deren ZimmerID nicht NULL ist.
*/


/* Aufgabe 19: Laufende Verordnungen
   Zeige alle Medikamentenverordnungen, deren EndDatum NULL ist.
*/


/* Aufgabe 20: Abgesagte Termine
   Zeige alle Termine mit dem Status 'abgesagt'.
   Sortiere nach TerminDatum absteigend.
*/


/* Aufgabe 21: Einzelzimmer auf einer Etage
   Zeige alle Zimmer mit Zimmertyp 'Einzelzimmer' und Etage = 1.
*/


/* Aufgabe 22: Medikamente nach Namen suchen
   Zeige MedikamentID, Name und PZN aller Medikamente,
   deren Name mit 'Paracetamol' beginnt. Verwende LIKE.
*/


/* Aufgabe 23: Patienten nach Geburtsdatum filtern
   Zeige Vorname, Nachname und Geburtsdatum aller Patienten,
   die vor dem 01.01.1960 geboren wurden.
   Sortiere nach Geburtsdatum aufsteigend.
   Hinweis: Das Datumsformat '19600101' ist für SQL Server eindeutig.
*/
