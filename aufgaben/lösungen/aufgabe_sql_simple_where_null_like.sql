USE KrankenhausDB;
GO

/* ============================================================
   SQL-Übungsaufgaben mit Lösungen: Datensätze auswählen: WHERE, NULL und LIKE

   Ziel: Tabellen kennenlernen, Spalten auswählen, filtern und sortieren.
   Unter jeder Aufgabenstellung steht eine kommentierte Musterlösung.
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

-- Lösung: WHERE beschränkt die Ausgabe auf eine Abteilung.
SELECT ArztID, Vorname, Nachname
FROM dbo.Aerzte
WHERE AbteilungID = 2;



/* Aufgabe 17: Aktive Aufenthalte
   Zeige alle Aufenthalte mit dem Status 'aktiv'.
*/

-- Lösung: Den gewünschten Status als Zeichenfolge vergleichen.
SELECT *
FROM dbo.Aufenthalte
WHERE Status = 'aktiv';



/* Aufgabe 18: Patienten mit Zimmer
   Zeige PatientID, Vorname, Nachname und ZimmerID aller Patienten,
   deren ZimmerID nicht NULL ist.
*/

-- Lösung: NULL wird mit IS NOT NULL geprüft, nicht mit einem Ungleichheitszeichen.
SELECT PatientID, Vorname, Nachname, ZimmerID
FROM dbo.Patienten
WHERE ZimmerID IS NOT NULL;



/* Aufgabe 19: Laufende Verordnungen
   Zeige alle Medikamentenverordnungen, deren EndDatum NULL ist.
*/

-- Lösung: IS NULL findet Verordnungen ohne gespeichertes Enddatum.
SELECT *
FROM dbo.Medikamentenverordnungen
WHERE EndDatum IS NULL;



/* Aufgabe 20: Abgesagte Termine
   Zeige alle Termine mit dem Status 'abgesagt'.
   Sortiere nach TerminDatum absteigend.
*/

-- Lösung: Abgesagte Termine auswählen und die neuesten zuerst anzeigen.
SELECT *
FROM dbo.Termine
WHERE Status = 'abgesagt'
ORDER BY TerminDatum DESC;



/* Aufgabe 21: Einzelzimmer auf einer Etage
   Zeige alle Zimmer mit Zimmertyp 'Einzelzimmer' und Etage = 1.
*/

-- Lösung: AND verlangt, dass beide Bedingungen zutreffen.
SELECT *
FROM dbo.Zimmer
WHERE Zimmertyp = 'Einzelzimmer'
  AND Etage = 1;



/* Aufgabe 22: Medikamente nach Namen suchen
   Zeige MedikamentID, Name und PZN aller Medikamente,
   deren Name mit 'Paracetamol' beginnt. Verwende LIKE.
*/

-- Lösung: Das Prozentzeichen steht für beliebig viele nachfolgende Zeichen.
SELECT MedikamentID, Name, PZN
FROM dbo.Medikamente
WHERE Name LIKE 'Paracetamol%';



/* Aufgabe 23: Patienten nach Geburtsdatum filtern
   Zeige Vorname, Nachname und Geburtsdatum aller Patienten,
   die vor dem 01.01.1960 geboren wurden.
   Sortiere nach Geburtsdatum aufsteigend.
   Hinweis: Das Datumsformat '19600101' ist für SQL Server eindeutig.
*/

-- Lösung: Die Grenze ist exklusiv: Der 01.01.1960 selbst gehört nicht dazu.
SELECT Vorname, Nachname, Geburtsdatum
FROM dbo.Patienten
WHERE Geburtsdatum < '19600101'
ORDER BY Geburtsdatum ASC;

