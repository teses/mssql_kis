/* ============================================================
   DB Insert Beispiele - KrankenhausDB / Microsoft SQL Server

   INSERT fügt neue Datensätze in eine Tabelle ein.
   Die Spaltenliste legt fest, welche Spalten befüllt werden.
   Anzahl und Reihenfolge der Werte müssen zur Spaltenliste passen.
   IDENTITY-Spalten erhalten ihre ID automatisch und werden hier ausgelassen.

   Die Beispiele ergänzen Daten in der Schulungsdatenbank.
   Erneutes Ausführen fügt weitere Datensätze hinzu.
   Jeden nummerierten Block vollständig ausführen.
   Die SELECT-Abfrage danach zeigt die eingefügten Beispieldaten.
   ============================================================ */

USE KrankenhausDB;
GO


-- Beispiel 1: Einen einzelnen Datensatz einfügen.
-- VersicherungID wird automatisch erzeugt. Nur der Name wird angegeben.
INSERT INTO dbo.Versicherungen (Name)
VALUES ('Insertdemo-Kasse');

SELECT VersicherungID, Name
FROM dbo.Versicherungen
WHERE Name = 'Insertdemo-Kasse';
GO


-- Beispiel 2: Optionale Spalten auslassen.
-- Beschreibung und PZN erlauben NULL und haben keinen anderen DEFAULT.
-- Da beide Spalten fehlen, erhalten sie hier automatisch NULL.
INSERT INTO dbo.Medikamente (Name)
VALUES ('Insertdemo-Medikament ohne Zusatzangaben');

SELECT MedikamentID, Name, Beschreibung, PZN
FROM dbo.Medikamente
WHERE Name = 'Insertdemo-Medikament ohne Zusatzangaben';
GO


-- Beispiel 3: Einen Patienten mit Fremdschlüssel und NULL einfügen.
-- VersicherungID = 1 muss vorhanden sein; sie stammt aus den Testdaten.
-- ZimmerID darf NULL sein: Der neue Patient hat noch kein Zimmer.
-- NULL steht ohne Anführungszeichen. Das Datum hat das Format JJJJMMTT.
SELECT VersicherungID, Name
FROM dbo.Patienten
 

INSERT INTO dbo.Patienten
    (VersicherungID, ZimmerID, Vorname, Nachname, Geburtsdatum)
VALUES
    (1, NULL, 'Lea', 'Insertdemo', '19900412');

SELECT PatientID, VersicherungID, ZimmerID, Vorname, Nachname, Geburtsdatum
FROM dbo.Patienten
WHERE Vorname = 'Lea' AND Nachname = 'Insertdemo';
GO


-- Beispiel 4: Masseninsert mit mehreren VALUES-Zeilen.
-- Eine INSERT-Anweisung fügt drei Medikamente ein.
-- Jede Klammer enthält eine Zeile; zwischen den Zeilen stehen Kommas.
-- Die letzte Zeile endet mit einem Semikolon.
INSERT INTO dbo.Medikamente (Name, Beschreibung, PZN)
VALUES
    ('Insertdemo-Masseninsert A', 'Fiktives Schulungsmedikament A', NULL),
    ('Insertdemo-Masseninsert B', 'Fiktives Schulungsmedikament B', NULL),
    ('Insertdemo-Masseninsert C', 'Fiktives Schulungsmedikament C', NULL);


SELECT MedikamentID, Name, Beschreibung, PZN
FROM dbo.Medikamente
WHERE Name IN (
    'Insertdemo-Masseninsert A',
    'Insertdemo-Masseninsert B',
    'Insertdemo-Masseninsert C'
);
GO


-- Beispiel 5: Masseninsert aus dem Ergebnis einer SELECT-Abfrage.
-- Für jede gefundene Abteilung wird ein fiktiver Arzt eingefügt.
-- Die AbteilungID kommt aus der Tabelle, die Namen sind feste Beispielwerte.
-- Alle verwendeten AbteilungIDs existieren damit bereits als Fremdschlüsselziel.
-- Zuerst prüfen, welche Zeilen die SELECT-Abfrage liefert.
SELECT AbteilungID, 'Alex' AS Vorname, 'Insertdemo' AS Nachname
FROM dbo.Abteilungen
WHERE AbteilungID IN (1, 2, 3);

-- Hinter INSERT steht hier SELECT anstelle von VALUES.
-- Jede Ergebniszeile der SELECT-Abfrage wird als neue Zeile eingefügt.
INSERT INTO dbo.Aerzte (AbteilungID, Vorname, Nachname)
SELECT AbteilungID, 'Alex', 'Insertdemo'
FROM dbo.Abteilungen
WHERE AbteilungID IN (1, 2, 3);


SELECT ArztID, AbteilungID, Vorname, Nachname
FROM dbo.Aerzte
WHERE Vorname = 'Alex' AND Nachname = 'Insertdemo';
GO



-- Beispiel 6

-- Tabelle inklusive Daten kopieren
-- Die Tabelle enthält nur die Daten
-- Alle indexbasierten Eigenschaften werden nicht in die neue Tabelle übernommen
-- PK, FK, CHECK, DEFAULT, Trigger, Indexe

SELECT * 
INTO Patienten_Bak 
FROM Patienten;

SELECT * FROM  Patienten_Bak

-- Nur die Struktur
SELECT * 
INTO Patienten_Bak2 
FROM Patienten 
WHERE 1=0 ;
SELECT * FROM  Patienten_Bak2

-- nur bestimmte sichern
SELECT * 
INTO Patienten_Bak3 
FROM Patienten 
WHERE Vorname LIKE 'M%';
SELECT * FROM  Patienten_Bak3
GO

-- nur bestimmte Spalten
SELECT Vorname,Nachname
INTO Patienten_Bak4 
FROM Patienten 
WHERE Vorname LIKE 'A%';
SELECT * FROM  Patienten_Bak4
GO


EXEC sp_help 'Patienten_Bak2'
EXEC sp_help 'Patienten'
