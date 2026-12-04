# Stored Procedures kurz erklärt

Eine **Stored Procedure** ist eine unter einem Namen in der Datenbank gespeicherte Folge von SQL-Anweisungen. Sie kann beispielsweise Patienten suchen oder Aufenthalte zählen. Dieselbe Prozedur lässt sich mit unterschiedlichen Werten wiederverwenden.

`CREATE OR ALTER PROCEDURE` legt die Prozedur an oder aktualisiert ihre Definition. Erst ein Aufruf mit `EXEC` führt ihre Anweisungen aus. Prozeduren können Daten lesen und auch verändern; die Beispiele in diesem Ordner lesen nur Daten.

Die folgenden Beispiele verwenden die `KrankenhausDB`. Wähle diese Datenbank in SSMS aus und führe zuerst `stored_procedures_beispiele.sql` aus.

## Parameter: Werte hineingeben

Ein **Eingabeparameter** ist ein benannter Platzhalter mit einem Datentyp. In der Patientensuche heißt er `@Nachname` und hat den Typ `VARCHAR(50)` für einen Text mit maximal 50 Bytes.

```sql
-- Die Prozedur sucht Nachnamen, die den Text 'Müll' enthalten.
EXEC dbo.usp_Beispiel_PatientenSuchen @Nachname = 'Müll';
```

Beim Aufruf erhält `@Nachname` den Wert `'Müll'`. Die Prozedur verwendet diesen Wert in ihrer `WHERE`-Bedingung. Für einen anderen Suchtext änderst du nur den Aufruf.

Ein Parameter mit Standardwert, etwa `@Nachname VARCHAR(50) = NULL`, darf beim Aufruf weggelassen werden. Dann gilt der Standardwert. Was `NULL` bewirkt, muss die Prozedur selbst festlegen.

## OUTPUT: Einen Wert zurückbekommen

Ein **OUTPUT-Parameter** kann einen berechneten Wert an eine Variable des Aufrufers zurückgeben. Die folgende Prozedur bekommt eine PatientID und gibt die Anzahl der gespeicherten Aufenthalte zurück:

```sql
CREATE OR ALTER PROCEDURE dbo.usp_Beispiel_AufenthalteZaehlen
    @PatientID INT,
    @Anzahl INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- Die Zuweisung speichert die Anzahl im OUTPUT-Parameter.
    SELECT @Anzahl = COUNT(*)
    FROM dbo.Aufenthalte
    WHERE PatientID = @PatientID;
END;
GO
```

Beim Aufruf wird eine eigene Variable mit dem OUTPUT-Parameter verbunden:

```sql
-- Die Variable empfängt das Ergebnis für PatientID 1.
DECLARE @AnzahlAufenthalte INT;

EXEC dbo.usp_Beispiel_AufenthalteZaehlen
    @PatientID = 1,
    @Anzahl = @AnzahlAufenthalte OUTPUT;

-- Den empfangenen Wert anzeigen; er könnte auch weiterverarbeitet werden.
SELECT @AnzahlAufenthalte AS AnzahlAufenthalte;
```

`@Anzahl` gehört zur Prozedur, `@AnzahlAufenthalte` zum aufrufenden SQL-Code. **OUTPUT muss in der Definition und beim Aufruf stehen**, damit der geänderte Wert beim Aufrufer ankommt. Ohne passende Aufenthalte liefert dieses Beispiel `0`.

Ein gewöhnliches `SELECT` kann eine ganze Ergebnistabelle liefern. `OUTPUT` gibt hier dagegen einen einzelnen Wert an eine Variable zurück. `SET NOCOUNT ON` unterdrückt lediglich Meldungen über betroffene Zeilen; Ergebnisse werden weiterhin ausgegeben.

## OUTPUT und RETURN: Was ist der Unterschied?

**OUTPUT** gibt Werte über benannte Parameter zurück. Eine Prozedur kann mehrere OUTPUT-Parameter mit unterschiedlichen Datentypen haben. **RETURN** beendet die Prozedur und liefert einen einzelnen ganzzahligen Rückgabecode (`INT`). Häufig bedeutet `0` Erfolg; die Bedeutung weiterer Codes legt die Prozedur fest.

Im kleinen Beispiel liefert OUTPUT das Rechenergebnis, RETURN den Status:

```sql
CREATE OR ALTER PROCEDURE dbo.usp_Beispiel_OutputUndReturn
    @Zahl INT,
    @Doppelt INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- Das Rechenergebnis über den OUTPUT-Parameter zurückgeben.
    SET @Doppelt = @Zahl * 2;
    RETURN 0; -- Selbst gewählter Rückgabecode für Erfolg.
END;
GO

-- Zwei Variablen empfangen die beiden unterschiedlichen Rückgabewerte.
DECLARE @Ergebnis INT, @Status INT;

EXEC @Status = dbo.usp_Beispiel_OutputUndReturn
    @Zahl = 5,
    @Doppelt = @Ergebnis OUTPUT;

SELECT @Ergebnis AS Ergebnis, @Status AS Rueckgabecode;
```

Die Ausgabe ist `Ergebnis = 10` und `Rueckgabecode = 0`. Mit `EXEC @Status = ...` fängst du den RETURN-Wert ab; mit `@Doppelt = @Ergebnis OUTPUT` den OUTPUT-Wert.

Weitere Beispiele zum Anzeigen und Verwalten stehen in `stored_procedures_verwalten.sql`. Zum Üben gibt es `stored_procedures_aufgaben.sql` und separat `stored_procedures_loesungen.sql`.
