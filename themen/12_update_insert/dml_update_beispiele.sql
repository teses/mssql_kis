/* ============================================================
   DB Update Beispiele - KrankenhausDB / Microsoft SQL Server

   UPDATE ändert vorhandene Datensätze.
   SET bestimmt, welche Spalten neue Werte erhalten.
   WHERE bestimmt, welche Zeilen geändert werden.
   Ohne WHERE werden alle Zeilen der Tabelle geändert!

   Die Beispiele verändern die Daten der Schulungsdatenbank.
   Jeden nummerierten Block vollständig ausführen:
   zuerst prüfen, dann ändern, anschließend kontrollieren.
   Die verwendeten IDs stammen aus den vorhandenen Testdaten.
   ============================================================ */

USE KrankenhausDB;
GO


-- Beispiel 1: Eine Spalte bei einem Patienten ändern.
-- Der Primärschlüssel PatientID begrenzt die Änderung auf eine Zeile.
SELECT PatientID, Vorname, Nachname FROM dbo.Patienten WHERE PatientID = 1; 

UPDATE dbo.Patienten SET Nachname = 'Meier' WHERE PatientID = 1;

SELECT PatientID, Vorname, Nachname FROM dbo.Patienten WHERE PatientID = 1;
GO


-- Beispiel 2: Mehrere Spalten gleichzeitig ändern.
-- Die Zuweisungen hinter SET werden durch Kommas getrennt.
SELECT PatientID, Vorname, Nachname
FROM dbo.Patienten
WHERE PatientID = 2;

UPDATE dbo.Patienten
SET Vorname = 'Eva',
    Nachname = 'Becker'
WHERE PatientID = 2;

SELECT PatientID, Vorname, Nachname
FROM dbo.Patienten
WHERE PatientID = 2;
GO


-- Beispiel 3: Mehrere Zeilen mit einer Anweisung ändern.
-- IN wählt die Pflegekräfte mit den angegebenen IDs aus.
SELECT PersonalID, Vorname, Nachname, Qualifikation
FROM dbo.Pflegepersonal
WHERE PersonalID IN (2, 7, 12);

UPDATE dbo.Pflegepersonal
SET Qualifikation = 'Wundmanagement'
WHERE PersonalID IN (2, 7, 12);

SELECT PersonalID, Vorname, Nachname, Qualifikation
FROM dbo.Pflegepersonal
WHERE PersonalID IN (2, 7, 12);
GO


-- Beispiel 4: Die Zimmerzuordnung eines Patienten entfernen.
-- ZimmerID erlaubt NULL. Der Patient selbst bleibt erhalten.
-- NULL steht ohne Anführungszeichen und ist kein leerer Text.
SELECT PatientID, Vorname, Nachname, ZimmerID
FROM dbo.Patienten
WHERE PatientID = 4;

UPDATE dbo.Patienten
SET ZimmerID = NULL
WHERE PatientID = 4;

SELECT PatientID, Vorname, Nachname, ZimmerID
FROM dbo.Patienten
WHERE PatientID = 4;
GO


-- Beispiel 5: Einen neuen Wert aus einer vorhandenen Spalte berechnen.
-- Das Enddatum wird auf sieben Tage nach dem Startdatum gesetzt.
-- DATEADD(DAY, 7, StartDatum) addiert sieben Tage zum Startdatum.
-- Da StartDatum die Grundlage ist, verlängert erneutes Ausführen nicht weiter.
SELECT VerordnungID, StartDatum, EndDatum
FROM dbo.Medikamentenverordnungen
WHERE VerordnungID = 1;

UPDATE dbo.Medikamentenverordnungen
SET EndDatum = DATEADD(DAY, 7, StartDatum)
WHERE VerordnungID = 1;

SELECT VerordnungID, StartDatum, EndDatum
FROM dbo.Medikamentenverordnungen
WHERE VerordnungID = 1;
GO
