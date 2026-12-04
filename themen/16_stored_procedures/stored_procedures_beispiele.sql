USE KrankenhausDB;
GO

/* ============================================================
   Stored Procedures in MS SQL Server: Beispiele

   Vier Beispiele mit Eingabeparametern und einem OUTPUT-Parameter.
   Voraussetzung: Die Tabellen der KrankenhausDB sind vorhanden.
   CREATE OR ALTER wird ab SQL Server 2016 SP1 unterstützt.

   Eine Stored Procedure speichert SQL-Anweisungen unter einem Namen.
   Parameter übergeben Werte; EXEC führt die Prozedur aus.
   CREATE OR ALTER legt die Prozedur an oder aktualisiert sie.
   GO trennt jede Definition von ihrem anschließenden Beispielaufruf.
   SET NOCOUNT ON unterdrückt Meldungen über betroffene Zeilen;
   SELECT-Ergebnisse und COUNT-Berechnungen bleiben erhalten.

   Das Skript legt vier Prozeduren an und ruft sie anschließend auf.
   Die Prozeduren lesen Daten und ändern keine Tabelleninhalte.
   ============================================================ */


-- Beispiel 1: Patienten anhand eines Teils ihres Nachnamens suchen.
-- Der Eingabeparameter hat denselben Datentyp wie Patienten.Nachname.
CREATE OR ALTER PROCEDURE dbo.usp_Beispiel_PatientenSuchen
    @Nachname VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    -- Die Prozentzeichen erlauben weitere Zeichen vor und nach dem Suchtext.
    -- Enthält der Parameter selbst % oder _, gelten diese ebenfalls als Platzhalter.
    SELECT
        PatientID,
        Vorname,
        Nachname,
        Geburtsdatum
    FROM dbo.Patienten
    WHERE Nachname LIKE '%' + @Nachname + '%'
    ORDER BY Nachname, Vorname, PatientID;
END;
GO

-- Benannte Parameter machen den Aufruf gut lesbar, z. B. für Müller.
EXEC dbo.usp_Beispiel_PatientenSuchen @Nachname = 'Müll';
GO


-- Beispiel 2: Aktive Aufenthalte einer bestimmten Station anzeigen.
-- Der JOIN ergänzt die Aufenthalte um die Namen der Patienten.
CREATE OR ALTER PROCEDURE dbo.usp_Beispiel_AktiveAufenthalte
    @StationID INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Maßgeblich ist der gespeicherte Status, keine Berechnung zum heutigen Datum.
    SELECT
        a.AufenthaltID,
        a.StationID,
        p.PatientID,
        p.Vorname,
        p.Nachname,
        a.AufnahmeDatum,
        a.Status
    FROM dbo.Aufenthalte AS a
    INNER JOIN dbo.Patienten AS p
        ON a.PatientID = p.PatientID
    WHERE a.StationID = @StationID
      AND a.Status = 'aktiv'
    ORDER BY a.AufnahmeDatum, a.AufenthaltID;
END;
GO

EXEC dbo.usp_Beispiel_AktiveAufenthalte @StationID = 1;
GO


-- Beispiel 3: Termine in einem Zeitraum mit Patienten- und Arztnamen abrufen.
-- @Von ist eingeschlossen, @Bis ist ausgeschlossen; alle Statuswerte werden angezeigt.
CREATE OR ALTER PROCEDURE dbo.usp_Beispiel_TermineImZeitraum
    @Von DATETIME2,
    @Bis DATETIME2
AS
BEGIN
    SET NOCOUNT ON;

    -- Fehlende Grenzen und leere oder umgekehrte Zeiträume mit einer Meldung ablehnen.
    IF @Von IS NULL OR @Bis IS NULL OR @Von >= @Bis
    BEGIN
        THROW 50001, N'Von und Bis müssen angegeben sein; Von muss vor Bis liegen.', 1;
    END;

    -- Die offene Obergrenze erfasst Uhrzeiten ohne künstliches Tagesende 23:59:59.
    SELECT
        t.TerminID,
        t.TerminDatum,
        t.Status,
        p.PatientID,
        p.Vorname AS PatientVorname,
        p.Nachname AS PatientNachname,
        ar.ArztID,
        ar.Vorname AS ArztVorname,
        ar.Nachname AS ArztNachname
    FROM dbo.Termine AS t
    INNER JOIN dbo.Patienten AS p
        ON t.PatientID = p.PatientID
    INNER JOIN dbo.Aerzte AS ar
        ON t.ArztID = ar.ArztID
    WHERE t.TerminDatum >= @Von
      AND t.TerminDatum < @Bis
    ORDER BY t.TerminDatum, t.TerminID;
END;
GO

-- Heute ab 00:00 Uhr bis ausschließlich 00:00 Uhr in sieben Tagen.
-- Berechnete Parameterwerte vor dem EXEC-Aufruf in Variablen speichern.
DECLARE @Von DATETIME2 = CAST(GETDATE() AS DATE);
DECLARE @Bis DATETIME2 = DATEADD(DAY, 7, @Von);

EXEC dbo.usp_Beispiel_TermineImZeitraum @Von = @Von, @Bis = @Bis;
GO


-- Beispiel 4: Die Anzahl aller Aufenthalte eines Patienten per OUTPUT zurückgeben.
-- OUTPUT gibt einen einzelnen Wert an eine Variable des Aufrufers zurück.
CREATE OR ALTER PROCEDURE dbo.usp_Beispiel_AufenthalteZaehlen
    @PatientID INT,
    @Anzahl INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- COUNT(*) zählt aktive und abgeschlossene Aufenthalte, ohne Treffer ergibt sich 0.
    -- Auch eine unbekannte PatientID ergibt 0; eine Existenzprüfung erfolgt hier nicht.
    SELECT @Anzahl = COUNT(*)
    FROM dbo.Aufenthalte
    WHERE PatientID = @PatientID;
END;
GO

-- OUTPUT muss sowohl in der Definition als auch beim Aufruf angegeben werden.
DECLARE @AnzahlAufenthalte INT;

EXEC dbo.usp_Beispiel_AufenthalteZaehlen
    @PatientID = 1,
    @Anzahl = @AnzahlAufenthalte OUTPUT;

-- Der zurückgegebene Wert kann anschließend angezeigt oder weiterverwendet werden.
SELECT @AnzahlAufenthalte AS AnzahlAufenthalte;
GO
