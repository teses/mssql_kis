/* ============================================================
   Lösung: Tabellen für Patientenrechnungen
   MS SQL Server / SQL Server Express

   Voraussetzung: Die Tabellen Patienten, Aerzte und Behandlungen
   aus ddl_create_tables.sql sind bereits vorhanden.
   Reihenfolge: 1. DDL, 2. DML-Testdaten, 3. DQL-Abfragen
   ============================================================ */

USE KrankenhausDB;
GO

/* Rechnungskopf: Patient und ausstellender Arzt sind Pflicht.
   ArztID bezeichnet hier den Aussteller, nicht den Behandler. */
CREATE TABLE dbo.Rechnungen (
    RechnungID INT IDENTITY(1,1) NOT NULL,
    Rechnungsnummer VARCHAR(30) NOT NULL,
    PatientID INT NOT NULL,
    ArztID INT NOT NULL,
    Rechnungsdatum DATE NOT NULL,
    FaelligAm DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,

    CONSTRAINT PK_Rechnungen
        PRIMARY KEY (RechnungID),

    CONSTRAINT UQ_Rechnungen_Rechnungsnummer
        UNIQUE (Rechnungsnummer),

    CONSTRAINT FK_Rechnungen_Patienten
        FOREIGN KEY (PatientID)
        REFERENCES dbo.Patienten(PatientID),

    CONSTRAINT FK_Rechnungen_Aerzte
        FOREIGN KEY (ArztID)
        REFERENCES dbo.Aerzte(ArztID),

    CONSTRAINT CK_Rechnungen_FaelligAm
        CHECK (FaelligAm >= Rechnungsdatum),

    CONSTRAINT CK_Rechnungen_Status
        CHECK (Status IN ('offen', 'bezahlt', 'storniert'))
);
GO

/* Rechnungspositionen: BehandlungID darf NULL sein, zum Beispiel
   bei einem Zimmerzuschlag ohne Bezug zu einer Behandlung.
   Menge und Einzelpreis werden gespeichert;
   Positionsbetrag und Rechnungssumme werden später berechnet. */
CREATE TABLE dbo.Rechnungspositionen (
    PositionID INT IDENTITY(1,1) NOT NULL,
    RechnungID INT NOT NULL,
    BehandlungID INT NULL,
    Positionsnummer INT NOT NULL,
    Bezeichnung NVARCHAR(200) NOT NULL,
    Menge INT NOT NULL,
    Einzelpreis DECIMAL(12,2) NOT NULL,

    CONSTRAINT PK_Rechnungspositionen
        PRIMARY KEY (PositionID),

    CONSTRAINT FK_Rechnungspositionen_Rechnungen
        FOREIGN KEY (RechnungID)
        REFERENCES dbo.Rechnungen(RechnungID),

    CONSTRAINT FK_Rechnungspositionen_Behandlungen
        FOREIGN KEY (BehandlungID)
        REFERENCES dbo.Behandlungen(BehandlungID),

    /* Die Kombination ist eindeutig: Eine andere Rechnung darf
       ebenfalls eine Position mit der Nummer 1 enthalten. */
    CONSTRAINT UQ_Rechnungspositionen_Rechnung_Position
        UNIQUE (RechnungID, Positionsnummer),

    CONSTRAINT CK_Rechnungspositionen_Positionsnummer
        CHECK (Positionsnummer > 0),

    CONSTRAINT CK_Rechnungspositionen_Menge
        CHECK (Menge > 0),

    CONSTRAINT CK_Rechnungspositionen_Einzelpreis
        CHECK (Einzelpreis >= 0)
);
GO
