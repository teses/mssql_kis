USE KrankenhausDB;
GO

/* ============================================================
   WHERE: Lösungen zum Filtern in MS SQL Server

   Musterlösungen zu den zehn Aufgaben in dql_where_aufgaben.sql.
   Unter jeder Aufgabenstellung steht eine kommentierte Lösung.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.
   ============================================================ */


/* Aufgabe 1: Ärzte einer Abteilung
   Zeige ArztID, Vorname, Nachname und AbteilungID aus dbo.Aerzte.
   Berücksichtige nur Ärzte mit AbteilungID = 4.
   Sortiere nach Nachname, Vorname und ArztID aufsteigend.
*/

-- = wählt die Ärzte aus, deren AbteilungID genau 4 ist.
SELECT
    ArztID,
    Vorname,
    Nachname,
    AbteilungID
FROM dbo.Aerzte
WHERE AbteilungID = 4
ORDER BY Nachname, Vorname, ArztID;


/* Aufgabe 2: Noch nicht durchgeführte Termine
   Zeige TerminID, PatientID, TerminDatum und Status aus dbo.Termine.
   Schließe alle Termine mit Status 'durchgeführt' aus.
   Geplante und abgesagte Termine sollen enthalten sein.
   Verwende den Vergleichsoperator <>.
   Sortiere nach TerminDatum und TerminID aufsteigend.
*/

-- <> bedeutet ungleich; Status ist laut DDL als NOT NULL definiert.
-- Damit bleiben hier die Statuswerte 'geplant' und 'abgesagt' übrig.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
WHERE Status <> N'durchgeführt'
ORDER BY TerminDatum, TerminID;


/* Aufgabe 3: Einzelzimmer auf Etage 2
   Zeige ZimmerID, ZimmerNr, Etage und Zimmertyp aus dbo.Zimmer.
   Berücksichtige nur Einzelzimmer auf Etage 2.
   Verbinde die beiden Bedingungen mit AND.
   Sortiere nach ZimmerNr und ZimmerID aufsteigend.
*/

-- AND verlangt, dass beide Bedingungen gleichzeitig erfüllt sind.
SELECT
    ZimmerID,
    ZimmerNr,
    Etage,
    Zimmertyp
FROM dbo.Zimmer
WHERE Etage = 2
  AND Zimmertyp = N'Einzelzimmer'
ORDER BY ZimmerNr, ZimmerID;


/* Aufgabe 4: Mehrbettzimmer auf Etage 3
   Zeige ZimmerID, ZimmerNr, Etage und Zimmertyp aus dbo.Zimmer.
   Gesucht sind Zweibettzimmer oder Dreibettzimmer auf Etage 3.
   Verwende AND, OR und passende Klammern.
   Die Einschränkung auf Etage 3 muss für beide Zimmertypen gelten.
   Sortiere nach ZimmerNr und ZimmerID aufsteigend.
*/

-- AND wird vor OR ausgewertet.
-- Die Klammern verbinden beide Zimmertypen zu einer gemeinsamen Bedingung.
SELECT
    ZimmerID,
    ZimmerNr,
    Etage,
    Zimmertyp
FROM dbo.Zimmer
WHERE Etage = 3
  AND (Zimmertyp = N'Zweibettzimmer' OR Zimmertyp = N'Dreibettzimmer')
ORDER BY ZimmerNr, ZimmerID;


SELECT
    ZimmerID,
    ZimmerNr,
    Etage,
    Zimmertyp
FROM dbo.Zimmer
WHERE Etage = 3
  AND (Zimmertyp = N'Zweibettzimmer' OR Zimmertyp = N'Dreibettzimmer')
ORDER BY CAST(ZimmerNr AS INT), ZimmerID;





/* Aufgabe 5: Ärzte mehrerer Abteilungen
   Zeige ArztID, Vorname, Nachname und AbteilungID aus dbo.Aerzte.
   Berücksichtige nur die Abteilungen 2, 4 und 5.
   Verwende IN.
   Sortiere nach AbteilungID, Nachname, Vorname und ArztID aufsteigend.
*/

-- IN prüft, ob die AbteilungID in der angegebenen Liste vorkommt.
SELECT
    ArztID,
    Vorname,
    Nachname,
    AbteilungID
FROM dbo.Aerzte
WHERE AbteilungID IN (2, 4, 5)
ORDER BY AbteilungID, Nachname, Vorname, ArztID;


/* Aufgabe 6: Patienten nach Geburtszeitraum auswählen
   Zeige PatientID, Vorname, Nachname und Geburtsdatum aus dbo.Patienten.
   Gesucht sind Patienten, die vom 01.01.1980 bis zum 31.12.1999
   geboren wurden, jeweils einschließlich der beiden Grenzen.
   Verwende BETWEEN und Datumsliterale im Format YYYYMMDD.
   Sortiere nach Geburtsdatum und PatientID aufsteigend.
*/

-- BETWEEN schließt beide Grenzen ein.
-- Geburtsdatum ist DATE und enthält deshalb keine Uhrzeit.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.Patienten
WHERE Geburtsdatum BETWEEN '19800101' AND '19991231'
ORDER BY Geburtsdatum, PatientID;


/* Aufgabe 7: Verordnungen ohne Enddatum
   Zeige VerordnungID, BehandlungID, MedikamentID, StartDatum
   und EndDatum aus dbo.Medikamentenverordnungen.
   Berücksichtige nur Verordnungen, für die kein EndDatum gespeichert ist.
   Verwende IS NULL.
   Sortiere nach StartDatum und VerordnungID aufsteigend.
*/

-- Fehlende Werte werden mit IS NULL geprüft.
-- Ein Vergleich mit = NULL würde diese Zeilen nicht auswählen.
SELECT
    VerordnungID,
    BehandlungID,
    MedikamentID,
    StartDatum,
    EndDatum
FROM dbo.Medikamentenverordnungen
WHERE EndDatum IS NULL
ORDER BY StartDatum, VerordnungID;


/* Aufgabe 8: Patienten mit zugewiesenem Zimmer
   Zeige PatientID, Vorname, Nachname und ZimmerID aus dbo.Patienten.
   Berücksichtige nur Patienten mit einer gespeicherten ZimmerID.
   Verwende IS NOT NULL.
   Sortiere nach Nachname, Vorname und PatientID aufsteigend.
*/

-- IS NOT NULL wählt nur Zeilen mit vorhandener ZimmerID aus.
-- <> NULL ist dafür kein geeigneter Vergleich.
SELECT
    PatientID,
    Vorname,
    Nachname,
    ZimmerID
FROM dbo.Patienten
WHERE ZimmerID IS NOT NULL
ORDER BY Nachname, Vorname, PatientID;


/* Aufgabe 9: Medikamente nach Namensanfang suchen
   Zeige MedikamentID, Name und PZN aus dbo.Medikamente.
   Gesucht sind Medikamente, deren Name mit 'Ibuprofen' beginnt.
   Hinter dem Namensanfang dürfen beliebig viele Zeichen folgen.
   Verwende LIKE.
   Sortiere nach Name und MedikamentID aufsteigend.
*/

-- % steht für beliebig viele Zeichen, auch für kein Zeichen.
-- Der Platzhalter steht hinten, weil der Name mit Ibuprofen beginnen soll.
SELECT
    MedikamentID,
    Name,
    PZN
FROM dbo.Medikamente
WHERE Name LIKE 'Ibuprofen%'
ORDER BY Name, MedikamentID;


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

-- Der 01.12.2026 um 00:00 Uhr ist eingeschlossen.
-- Der 01.01.2027 um 00:00 Uhr ist ausgeschlossen.
-- So werden auch alle Uhrzeiten am 31.12.2026 berücksichtigt.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
WHERE TerminDatum >= '20261201'
  AND TerminDatum < '20270101'
ORDER BY TerminDatum, TerminID;
