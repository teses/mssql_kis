/* ============================================================
   ALTER TABLE in Microsoft SQL Server: Beispiele

   Die Abschnitte der Reihe nach in SSMS ausführen.
   Die beiden Testtabellen werden in KrankenhausDB neu angelegt.
   Für einen Neustart zuerst den optionalen Aufräumblock am Ende
   ausführen. GO trennt die Ausführungsblöcke in SSMS.

   Grundformen:
   ALTER TABLE Tabelle ADD Spalte Datentyp NULL;
   ALTER TABLE Tabelle ALTER COLUMN Spalte Datentyp NOT NULL;
   ALTER TABLE Tabelle DROP COLUMN Spalte;
   ALTER TABLE Tabelle ADD CONSTRAINT Name ...;
   ALTER TABLE Tabelle DROP CONSTRAINT Name;
   ============================================================ */

USE KrankenhausDB;
GO

-- Vorbereitung: Zwei Testtabellen, zunächst ohne Fremdschlüssel.
-- Die Namen unterscheiden sich von den regulären Kurstabellen.
CREATE TABLE dbo.AlterDemo_Stationen (
    StationID INT NOT NULL,
    Bezeichnung NVARCHAR(50) NOT NULL,
    CONSTRAINT PK_AlterDemo_Stationen PRIMARY KEY (StationID)
);

CREATE TABLE dbo.AlterDemo_Patienten (
    PatientID INT NOT NULL,
    Nachname NVARCHAR(30) NOT NULL,
    Zimmernummer SMALLINT NULL,
    StationID INT NULL,
    CONSTRAINT PK_AlterDemo_Patienten PRIMARY KEY (PatientID)
);
GO

-- Testdaten: Ein Patient hat bereits eine Station, der andere noch nicht.
INSERT INTO dbo.AlterDemo_Stationen (StationID, Bezeichnung)
VALUES (1, N'Kardiologie'), (2, N'Chirurgie');

INSERT INTO dbo.AlterDemo_Patienten
    (PatientID, Nachname, Zimmernummer, StationID)
VALUES
    (1, N'Muster', 101, 1),
    (2, N'Beispiel', 102, NULL);
GO


-- Beispiel 1: Neue Spalten hinzufügen.
-- Vorhandene Zeilen erhalten in diesen beiden Spalten zunächst NULL.
ALTER TABLE dbo.AlterDemo_Patienten
ADD Email NVARCHAR(100) NULL,
    Notiz NVARCHAR(200) NULL;
GO


-- Beispiel 2: Textlänge vergrößern und einen Datentyp ändern.
-- Bei ALTER COLUMN werden Datentyp und NULL / NOT NULL angegeben.
-- Vorhandene Werte müssen zum neuen Datentyp und zur neuen Länge passen.
ALTER TABLE dbo.AlterDemo_Patienten
ALTER COLUMN Email NVARCHAR(254) NULL;

ALTER TABLE dbo.AlterDemo_Patienten
ALTER COLUMN Zimmernummer INT NULL;
GO


-- Beispiel 3: Eine vorhandene Spalte zum Pflichtfeld machen.
-- Zuerst NULL-Werte füllen, sonst scheitert die Umstellung auf NOT NULL.
UPDATE dbo.AlterDemo_Patienten
SET Email = CONCAT(N'patient', PatientID, N'@example.org')
WHERE Email IS NULL;
GO

ALTER TABLE dbo.AlterDemo_Patienten
ALTER COLUMN Email NVARCHAR(254) NOT NULL;
GO

-- Mit NULL lässt sich die Pflicht wieder aufheben.
ALTER TABLE dbo.AlterDemo_Patienten
ALTER COLUMN Email NVARCHAR(254) NULL;
GO


-- Beispiel 4: Neue Pflichtspalte mit benanntem DEFAULT-Constraint.
-- Bestehende Zeilen erhalten bei dieser neuen NOT-NULL-Spalte den Wert 1.
-- Neue Zeilen erhalten ebenfalls 1, wenn Aktiv beim INSERT ausgelassen wird.
ALTER TABLE dbo.AlterDemo_Patienten
ADD Aktiv BIT NOT NULL
    CONSTRAINT DF_AlterDemo_Patienten_Aktiv DEFAULT (1);
GO

SELECT PatientID, Nachname, Aktiv
FROM dbo.AlterDemo_Patienten
ORDER BY PatientID;
GO

-- Den Standardwert entfernen: Die Spalte und vorhandene Werte bleiben bestehen.
-- Künftige INSERTs müssen Aktiv nun ausdrücklich angeben, da es NOT NULL ist.
ALTER TABLE dbo.AlterDemo_Patienten
DROP CONSTRAINT DF_AlterDemo_Patienten_Aktiv;
GO


-- Beispiel 5: Einen CHECK-Constraint hinzufügen und wieder entfernen.
-- WITH CHECK prüft auch die vorhandenen Zeilen auf die neue Bedingung.
-- Zimmernummer darf hier weiterhin NULL sein; CHECK ersetzt kein NOT NULL.
ALTER TABLE dbo.AlterDemo_Patienten WITH CHECK
ADD CONSTRAINT CK_AlterDemo_Patienten_Zimmernummer
    CHECK (Zimmernummer BETWEEN 1 AND 9999);
GO

-- Optional einzeln ausführen: Wird wegen des CHECK-Constraints abgelehnt.
-- UPDATE dbo.AlterDemo_Patienten SET Zimmernummer = -1 WHERE PatientID = 1;

ALTER TABLE dbo.AlterDemo_Patienten
DROP CONSTRAINT CK_AlterDemo_Patienten_Zimmernummer;
GO


-- Beispiel 6: Einen Fremdschlüssel nachträglich hinzufügen.
-- Jede belegte StationID muss in der Stationstabelle vorhanden sein.
-- Dort ist StationID ein Primärschlüssel; NULL bleibt bei Patienten erlaubt.
-- WITH CHECK prüft auch bereits gespeicherte Zuordnungen.
ALTER TABLE dbo.AlterDemo_Patienten WITH CHECK
ADD CONSTRAINT FK_AlterDemo_Patienten_Stationen
    FOREIGN KEY (StationID)
    REFERENCES dbo.AlterDemo_Stationen (StationID);
GO

-- Optional einzeln ausführen: Station 999 existiert nicht, das UPDATE scheitert.
-- UPDATE dbo.AlterDemo_Patienten SET StationID = 999 WHERE PatientID = 1;


-- Beispiel 7: Den Fremdschlüssel entfernen.
-- StationID und die gespeicherten Zuordnungen bleiben bestehen.
-- Die Beziehung wird danach nicht mehr durch diesen Constraint geprüft.
ALTER TABLE dbo.AlterDemo_Patienten
DROP CONSTRAINT FK_AlterDemo_Patienten_Stationen;
GO


-- Beispiel 8: Eine Spalte entfernen.
-- DROP COLUMN löscht auch alle darin gespeicherten Werte.
-- Abhängige Constraints müssen vorher entfernt werden, wie bei Aktiv oben.
ALTER TABLE dbo.AlterDemo_Patienten
DROP COLUMN Notiz, Aktiv;
GO


-- Ergebnis: Daten sowie die geänderte Tabellenstruktur anzeigen.
SELECT *
FROM dbo.AlterDemo_Patienten
ORDER BY PatientID;

EXEC sys.sp_help N'dbo.AlterDemo_Patienten';
GO


-- Optional aufräumen: Nur die Testtabellen dieses Beispiels löschen.
-- Die verweisende Tabelle wird zuerst entfernt, falls der Fremdschlüssel
-- bei einer schrittweisen Vorführung noch vorhanden ist.
/*
DROP TABLE IF EXISTS dbo.AlterDemo_Patienten;
DROP TABLE IF EXISTS dbo.AlterDemo_Stationen;
GO
*/
