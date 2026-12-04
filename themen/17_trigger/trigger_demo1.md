# Trigger-Demo 2: Zimmerwechsel in der vorhandenen Patiententabelle loggen

**Ziel:** Immer wenn sich das Zimmer eines Patienten ändert, schreibt ein Trigger automatisch in eine Log-Tabelle: **Welcher Patient wurde wann von welchem Zimmer in welches Zimmer verlegt?**

**Vorbereitung:** Verwendet werden die vorhandenen Tabellen `dbo.Patienten` und `dbo.Zimmer` in `KrankenhausDB`. Bei den Patienten steht die Zuordnung in `ZimmerID`. 

## 1. Die Log-Tabelle anlegen

```sql
USE KrankenhausDB;
GO

-- Jeder Eintrag hält die alte und neue Zimmerzuordnung fest.
-- NULL bedeutet: Dem Patienten ist kein Zimmer zugewiesen.
CREATE TABLE dbo.PatientenZimmerLog (
    LogID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    PatientID INT NOT NULL,
    VonZimmerID INT NULL,
    NachZimmerID INT NULL,
    VerlegtAm DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO
```

## 2. Den Trigger auf dbo.Patienten anlegen

```sql
-- Die Triggerdefinition steht in einem eigenen Batch.
GO
CREATE OR ALTER TRIGGER dbo.trg_Patienten_Zimmerwechsel
ON dbo.Patienten
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- deleted enthält das alte Zimmer, inserted das neue Zimmer.
    -- Die PatientID bleibt unverändert und verbindet beide Zeilen.
    -- INSERT ... SELECT protokolliert auch mehrere Patienten auf einmal.
    INSERT INTO dbo.PatientenZimmerLog
        (PatientID, VonZimmerID, NachZimmerID)
    SELECT i.PatientID, d.ZimmerID, i.ZimmerID
    FROM inserted AS i
    INNER JOIN deleted AS d ON i.PatientID = d.PatientID
    -- Nur echte Änderungen loggen, auch Wechsel von oder zu NULL.
    WHERE i.ZimmerID <> d.ZimmerID
       OR (d.ZimmerID IS NULL AND i.ZimmerID IS NOT NULL)
       OR (d.ZimmerID IS NOT NULL AND i.ZimmerID IS NULL);
END;
GO
```

**Erklären:** `deleted` liefert die Werte vor dem Update und `inserted` die Werte danach. Die zusätzlichen `IS NULL`-Prüfungen berücksichtigen Patienten ohne Zimmerzuordnung. Eine Änderung etwa am Nachnamen erzeugt keinen Log-Eintrag, solange das Zimmer gleich bleibt. 


## 3. Einen vorhandenen Patienten verlegen und das Log zeigen

```sql
-- Vorher: das aktuelle Zimmer von Patient 1 anzeigen.
SELECT * FROM Patienten WHERE PatientID = 7; 
 
-- Nur den Patienten ändern: Den Log-Eintrag übernimmt der Trigger.
-- Patient zieht von Zimmer 2 zu NULL und dann in 3
UPDATE Patienten SET ZimmerID = 2 WHERE PatientID = 7  ;
UPDATE Patienten SET ZimmerID = NULL WHERE PatientID = 7  ;
UPDATE Patienten SET ZimmerID = 3 WHERE PatientID = 7  ;

  
-- Das LOG anzeigen
SELECT * FROM PatientenZimmerLog;
```

## 4. Gegenprobe: Gleiches Zimmer erzeugt keinen Log-Eintrag

```sql
-- Die Anzahl vor und nach einem Update ohne Zimmerwechsel vergleichen.
UPDATE Patienten SET ZimmerID = 3 WHERE PatientID = 7  ;
UPDATE Patienten SET ZimmerID = 3 WHERE PatientID = 7  ;
UPDATE Patienten SET ZimmerID = 3 WHERE PatientID = 7  ;

-- Das LOG anzeigen
SELECT * FROM PatientenZimmerLog;
```

**Erwartung:** Keinen neue Einträgeim LOG. Trigger läuft, schreibt aber keinen Eintrag, weil kein Zimmerwechsel stattgefunden hat.

## 5. Optional: Trigger und Log-Tabelle entfernen

Dieser Block entfernt den Trigger und die Log-Tabelle mit ihren Einträgen. Der Patient behält sein zuletzt zugewiesenes Zimmer.

```sql
-- Zuerst den Trigger entfernen, danach seine Log-Tabelle.
DROP TRIGGER IF EXISTS dbo.trg_Patienten_Zimmerwechsel;
DROP TABLE IF EXISTS dbo.PatientenZimmerLog;
GO
```
