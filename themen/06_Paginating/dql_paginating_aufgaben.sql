USE KrankenhausDB;
GO

/* ============================================================
   Paginating in MS SQL Server: Aufgaben

   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Verwende SELECT mit ORDER BY und OFFSET; je nach Aufgabe
   zusätzlich FETCH NEXT. JOINs sind nicht erforderlich.
   Die Beispiele stehen in dql_paginating_beispiele.sql.
   Bei wenigen passenden Datensätzen kann eine Seite leer sein.
   ============================================================ */


/* Aufgabe 1: Erste Patientenseite
   Zeige PatientID, Vorname und Nachname der ersten zehn Patienten.
   Sortiere nach PatientID aufsteigend.
   Verwende OFFSET und FETCH NEXT.
*/

-- Eigene Lösung:



/* Aufgabe 2: Dritte Seite einer alphabetischen Patientenliste
   Zeige PatientID, Vorname und Nachname auf Seite 3.
   Eine Seite soll fünf Patienten enthalten.
   Sortiere nach Nachname, Vorname und PatientID aufsteigend.
   Berechne zuerst, wie viele Zeilen übersprungen werden müssen.
*/

-- Eigene Lösung:



/* Aufgabe 3: Geplante Termine, späteste zuerst
   Zeige TerminID, PatientID, TerminDatum und Status.
   Berücksichtige nur Termine mit Status 'geplant'.
   Sortiere nach TerminDatum und TerminID absteigend.
   Zeige Seite 2 mit jeweils fünf Terminen pro Seite.
*/

-- Eigene Lösung:



/* Aufgabe 4: Alle Patienten ab Zeilenposition 21
   Zeige PatientID, Vorname und Nachname.
   Sortiere nach PatientID aufsteigend und überspringe 20 Zeilen.
   Gib alle übrigen Zeilen aus, ohne FETCH NEXT zu verwenden.
   Gemeint ist die Position im Ergebnis, nicht PatientID >= 21.
*/

-- Eigene Lösung:



/* Aufgabe 5: Seitennummer und Seitengröße als Variablen
   Zeige AufenthaltID, PatientID, AufnahmeDatum und Status
   von Aufenthalten mit Status 'aktiv'.
   Sortiere nach AufnahmeDatum und AufenthaltID aufsteigend.
   Verwende Variablen für Seitennummer 4 und Seitengröße 8.
   Berechne OFFSET aus den Variablen.

   Zusatzfrage: Was passiert, wenn es nur 20 aktive Aufenthalte gibt?
*/

-- Eigene Lösung:
