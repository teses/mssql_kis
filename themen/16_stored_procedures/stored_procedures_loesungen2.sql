USE KrankenhausDB;
GO

/* Aufgabe 1: Patienten suchen

   Suche Patienten anhand eines übergebenen Suchbegriffs.

   Der Suchbegriff soll sowohl im Vornamen als auch im Nachnamen gesucht
   werden. Auch Teile eines Namens sollen gefunden werden.

   Voraussetzung: Die Basistabellen der KrankenhausDB sind vorhanden. */

CREATE OR ALTER PROCEDURE dbo.usp_Aufgabe2_PatientenSuchen
    @Suchbegriff VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    -- Ein Teil des Vornamens oder Nachnamens reicht als Treffer.
    -- Prozentzeichen und Unterstriche im Suchbegriff gelten als LIKE-Platzhalter.
    SELECT
        PatientID,
        Vorname,
        Nachname,
        Geburtsdatum
    FROM dbo.Patienten
    WHERE Vorname LIKE '%' + @Suchbegriff + '%'
       OR Nachname LIKE '%' + @Suchbegriff + '%'
    ORDER BY Nachname, Vorname, PatientID;
END;
GO

-- Beispielaufrufe:
-- EXEC dbo.usp_Aufgabe2_PatientenSuchen @Suchbegriff = 'Müll';
-- EXEC dbo.usp_Aufgabe2_PatientenSuchen @Suchbegriff = 'Hans';


/* Aufgabe 2: Einen Patientenaufenthalt eintragen

   Trage für einen vorhandenen Patienten einen neuen Aufenthalt auf einer
   Station ein. Ordne dem Patienten dabei das angegebene Zimmer zu.

   Die Stored Procedure soll folgende Parameter erhalten:
   - Vorname
   - Nachname
   - Geburtsdatum
   - AufnahmeDatum
   - StationName
   - Zimmernr

   Der Status des neuen Aufenthalts soll automatisch auf aktiv gesetzt werden.

   Voraussetzung: Die Basistabellen der KrankenhausDB sind vorhanden.
   Das Schema speichert die aktuelle ZimmerID beim Patienten;
   Aufenthalte enthält die Station, aber keine historische Zimmerzuordnung. */

CREATE OR ALTER PROCEDURE dbo.usp_Aufgabe2_PatientenaufenthaltEintragen
    @Vorname VARCHAR(50),
    @Nachname VARCHAR(50),
    @Geburtsdatum DATE,
    @AufnahmeDatum DATE,
    @StationName VARCHAR(100),
    @Zimmernr VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    -- Name und Geburtsdatum bestimmen den vorhandenen Patienten.
    -- Die skalaren Unterabfragen brechen bei mehreren Treffern ab,
    -- damit keine beliebige Person, Station oder Zimmerzuordnung gewählt wird.
    DECLARE @PatientID INT = (
        SELECT PatientID
        FROM dbo.Patienten
        WHERE Vorname = @Vorname
          AND Nachname = @Nachname
          AND Geburtsdatum = @Geburtsdatum
    );

    IF @PatientID IS NULL
    BEGIN
        THROW 50021, N'Kein Patient mit diesem Namen und Geburtsdatum gefunden.', 1;
    END;

    -- Den Stationsnamen in die benötigte Fremdschlüssel-ID auflösen.
    DECLARE @StationID INT = (
        SELECT StationID
        FROM dbo.Stationen
        WHERE Name = @StationName
    );

    IF @StationID IS NULL
    BEGIN
        THROW 50022, N'Die angegebene Station wurde nicht gefunden.', 1;
    END;

    -- Die Zimmernummer muss zur ausgewählten Station gehören.
    DECLARE @ZimmerID INT = (
        SELECT ZimmerID
        FROM dbo.Zimmer
        WHERE StationID = @StationID
          AND ZimmerNr = @Zimmernr
    );

    IF @ZimmerID IS NULL
    BEGIN
        THROW 50023, N'Das Zimmer wurde auf der angegebenen Station nicht gefunden.', 1;
    END;

    IF @AufnahmeDatum IS NULL
    BEGIN
        THROW 50024, N'Das Aufnahmedatum muss angegeben werden.', 1;
    END;

    -- Zimmerwechsel und neuer Aufenthalt werden gemeinsam gespeichert.
    -- Schlägt eine Änderung fehl, nimmt die Transaktion beide Änderungen zurück.
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE dbo.Patienten
        SET ZimmerID = @ZimmerID
        WHERE PatientID = @PatientID;

        -- Ein beginnender Aufenthalt ist aktiv und hat noch kein Entlassungsdatum.
        INSERT INTO dbo.Aufenthalte
            (PatientID, StationID, AufnahmeDatum, EntlassungsDatum, Status)
        VALUES
            (@PatientID, @StationID, @AufnahmeDatum, NULL, 'aktiv');

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
GO

-- Beispielaufruf: Legt bei jedem Aufruf einen weiteren Aufenthalt an.
-- EXEC dbo.usp_Aufgabe2_PatientenaufenthaltEintragen
--     @Vorname = 'Hans', @Nachname = 'Müller', @Geburtsdatum = '19540312',
--     @AufnahmeDatum = '20261203', @StationName = 'Station IM-1', @Zimmernr = '101';


/* Aufgabe 3: Pflegepersonal eintragen

   Trage eine neue Pflegekraft mit Vorname, Nachname und dem Namen ihrer
   Abteilung ein.

   Die zugehörige Abteilungs-ID soll anhand des übergebenen Abteilungsnamens
   ermittelt werden.

   Voraussetzung: Die Basistabellen der KrankenhausDB sind vorhanden. */

CREATE OR ALTER PROCEDURE dbo.usp_Aufgabe2_PflegepersonalEintragen
    @Vorname VARCHAR(50),
    @Nachname VARCHAR(50),
    @AbteilungName VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    -- Die Abteilung muss bereits bestehen; mehrere gleichnamige Abteilungen
    -- führen durch die skalare Unterabfrage zu einem Fehler statt einer Zufallsauswahl.
    DECLARE @AbteilungID INT = (
        SELECT AbteilungID
        FROM dbo.Abteilungen
        WHERE Name = @AbteilungName
    );

    IF @AbteilungID IS NULL
    BEGIN
        THROW 50025, N'Die angegebene Abteilung wurde nicht gefunden.', 1;
    END;

    -- Qualifikation ist im Schema optional und bleibt ohne Angabe NULL.
    INSERT INTO dbo.Pflegepersonal (AbteilungID, Vorname, Nachname)
    VALUES (@AbteilungID, @Vorname, @Nachname);
END;
GO

-- Beispielaufruf: Fügt bei jedem Aufruf einen weiteren Datensatz ein.
-- EXEC dbo.usp_Aufgabe2_PflegepersonalEintragen
--     @Vorname = 'Anna', @Nachname = 'Beispiel', @AbteilungName = 'Kardiologie';


/* Aufgabe 4: Rechnungen suchen

   Suche Rechnungen anhand eines übergebenen Suchbegriffs.

   Gesucht werden soll:
   - im Kundennamen, also im Vor- und Nachnamen des Patienten,
   - in der Rechnungsnummer.

   Auch Teilbegriffe sollen gefunden werden.

   Voraussetzung: Basistabellen und die Rechnungstabellen aus
   Aufgaben/aufgabe_rechnungen/ddl_create_invoice_tables.sql sind vorhanden.
   Der Kunde ist in diesem Schema der Patient der Rechnung. */

CREATE OR ALTER PROCEDURE dbo.usp_Aufgabe2_RechnungenSuchen
    @Suchbegriff VARCHAR(101)
AS
BEGIN
    SET NOCOUNT ON;

    -- Der vollständige Patientenname erlaubt auch eine Suche nach Vorname Nachname.
    -- LIKE findet Teilbegriffe; % und _ im Suchbegriff bleiben Platzhalter.
    SELECT
        r.RechnungID,
        r.Rechnungsnummer,
        p.PatientID,
        p.Vorname,
        p.Nachname,
        r.Rechnungsdatum,
        r.FaelligAm,
        r.Status
    FROM dbo.Rechnungen AS r
    INNER JOIN dbo.Patienten AS p
        ON r.PatientID = p.PatientID
    WHERE CONCAT(p.Vorname, ' ', p.Nachname) LIKE '%' + @Suchbegriff + '%'
       OR r.Rechnungsnummer LIKE '%' + @Suchbegriff + '%'
    ORDER BY r.Rechnungsdatum DESC, r.Rechnungsnummer;
END;
GO

-- Beispielaufrufe:
-- EXEC dbo.usp_Aufgabe2_RechnungenSuchen @Suchbegriff = 'Müller';
-- EXEC dbo.usp_Aufgabe2_RechnungenSuchen @Suchbegriff = 'RE-TEST-001';


/* Aufgabe 5: Rechnungspositionen anzeigen

   Zeige alle Positionen einer Rechnung anhand ihrer Rechnungsnummer an.

   Voraussetzung: Basistabellen und die Rechnungstabellen aus
   Aufgaben/aufgabe_rechnungen/ddl_create_invoice_tables.sql sind vorhanden. */

CREATE OR ALTER PROCEDURE dbo.usp_Aufgabe2_RechnungspositionenAnzeigen
    @Rechnungsnummer VARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;

    -- Der JOIN verbindet die von außen bekannte Nummer mit der internen RechnungID.
    -- Der Positionsbetrag wird aus Menge und Einzelpreis berechnet.
    SELECT
        r.Rechnungsnummer,
        rp.PositionID,
        rp.Positionsnummer,
        rp.BehandlungID,
        rp.Bezeichnung,
        rp.Menge,
        rp.Einzelpreis,
        rp.Menge * rp.Einzelpreis AS Positionsbetrag
    FROM dbo.Rechnungen AS r
    INNER JOIN dbo.Rechnungspositionen AS rp
        ON r.RechnungID = rp.RechnungID
    WHERE r.Rechnungsnummer = @Rechnungsnummer
    ORDER BY rp.Positionsnummer;
END;
GO

-- Beispielaufruf:
-- EXEC dbo.usp_Aufgabe2_RechnungspositionenAnzeigen @Rechnungsnummer = 'RE-TEST-001';


/* Aufgabe 6: Rechnungen eines Arztes auflisten

   Liste alle Rechnungen auf, die ein bestimmter Arzt ausgestellt hat.

   Die Auswahl soll anhand des Arztnamens erfolgen.

   Voraussetzung: Basistabellen und die Rechnungstabellen aus
   Aufgaben/aufgabe_rechnungen/ddl_create_invoice_tables.sql sind vorhanden. */

CREATE OR ALTER PROCEDURE dbo.usp_Aufgabe2_RechnungenNachArzt
    @ArztName VARCHAR(101)
AS
BEGIN
    SET NOCOUNT ON;

    -- Rechnungen.ArztID bezeichnet den ausstellenden Arzt.
    -- Der Name darf vollständig oder als Teilbegriff angegeben werden;
    -- bei Namensgleichheit werden die Rechnungen aller passenden Ärzte angezeigt.
    SELECT
        r.RechnungID,
        r.Rechnungsnummer,
        r.Rechnungsdatum,
        r.FaelligAm,
        r.Status,
        ar.ArztID,
        ar.Vorname AS ArztVorname,
        ar.Nachname AS ArztNachname,
        p.PatientID,
        p.Vorname AS PatientVorname,
        p.Nachname AS PatientNachname
    FROM dbo.Rechnungen AS r
    INNER JOIN dbo.Aerzte AS ar
        ON r.ArztID = ar.ArztID
    INNER JOIN dbo.Patienten AS p
        ON r.PatientID = p.PatientID
    WHERE CONCAT(ar.Vorname, ' ', ar.Nachname) LIKE '%' + @ArztName + '%'
    ORDER BY r.Rechnungsdatum DESC, r.Rechnungsnummer;
END;
GO

-- Beispielaufrufe: LIKE-Platzhalter im Namen bleiben wirksam.
-- EXEC dbo.usp_Aufgabe2_RechnungenNachArzt @ArztName = 'Busch';
-- EXEC dbo.usp_Aufgabe2_RechnungenNachArzt @ArztName = 'Katharina Busch';
