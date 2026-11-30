/* ============================================================
   Krankenhaus-Datenbank
   MS SQL Server / SQL Server Express
   ============================================================ */
/* ============================================================
   1. Datenbank anlegen
   ============================================================ */

IF DB_ID('KrankenhausDB') IS NULL
BEGIN
    CREATE DATABASE KrankenhausDB;
END
GO


/* ============================================================
   2. Datenbank auswählen
   ============================================================ */

USE KrankenhausDB;
GO

/* ============================================================
   STAMMDATEN
   ============================================================ */

/* Versicherungen */
CREATE TABLE Versicherungen (
    VersicherungID INT IDENTITY(1,1) NOT NULL,
    Name VARCHAR(100) NOT NULL,

    CONSTRAINT PK_Versicherungen
        PRIMARY KEY (VersicherungID)
);


/* Abteilungen / Fachbereiche */
CREATE TABLE Abteilungen (
    AbteilungID INT IDENTITY(1,1) NOT NULL,
    Name VARCHAR(100) NOT NULL,

    CONSTRAINT PK_Abteilungen
        PRIMARY KEY (AbteilungID)
);


/* Ärzte */
CREATE TABLE Aerzte (
    ArztID INT IDENTITY(1,1) NOT NULL,
    AbteilungID INT NOT NULL,
    Vorname VARCHAR(50) NOT NULL,
    Nachname VARCHAR(50) NOT NULL,

    CONSTRAINT PK_Aerzte
        PRIMARY KEY (ArztID),

    CONSTRAINT FK_Aerzte_Abteilungen
        FOREIGN KEY (AbteilungID)
        REFERENCES Abteilungen(AbteilungID)
);


/* Pflegepersonal */
CREATE TABLE Pflegepersonal (
    PersonalID INT IDENTITY(1,1) NOT NULL,
    AbteilungID INT NOT NULL,
    Vorname VARCHAR(50) NOT NULL,
    Nachname VARCHAR(50) NOT NULL,
    Qualifikation VARCHAR(100) NULL,

    CONSTRAINT PK_Pflegepersonal
        PRIMARY KEY (PersonalID),

    CONSTRAINT FK_Pflegepersonal_Abteilungen
        FOREIGN KEY (AbteilungID)
        REFERENCES Abteilungen(AbteilungID)
);


/* ============================================================
   STATIONEN- UND ZIMMERMANAGEMENT
   ============================================================ */

/* Stationen */
CREATE TABLE Stationen (
    StationID INT IDENTITY(1,1) NOT NULL,
    AbteilungID INT NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Beschreibung VARCHAR(500) NULL,

    CONSTRAINT PK_Stationen
        PRIMARY KEY (StationID),

    CONSTRAINT FK_Stationen_Abteilungen
        FOREIGN KEY (AbteilungID)
        REFERENCES Abteilungen(AbteilungID)
);


/* Zimmer */
CREATE TABLE Zimmer (
    ZimmerID INT IDENTITY(1,1) NOT NULL,
    StationID INT NOT NULL,
    ZimmerNr VARCHAR(20) NOT NULL,
    Etage INT NULL,
    Zimmertyp VARCHAR(50) NOT NULL,

    CONSTRAINT PK_Zimmer
        PRIMARY KEY (ZimmerID),

    CONSTRAINT FK_Zimmer_Stationen
        FOREIGN KEY (StationID)
        REFERENCES Stationen(StationID)
);


/* Patienten */
CREATE TABLE Patienten (
    PatientID INT IDENTITY(1,1) NOT NULL,
    VersicherungID INT NOT NULL,
    ZimmerID INT NULL,
    Vorname VARCHAR(50) NOT NULL,
    Nachname VARCHAR(50) NOT NULL,
    Geburtsdatum DATE NOT NULL,

    CONSTRAINT PK_Patienten
        PRIMARY KEY (PatientID),

    CONSTRAINT FK_Patienten_Versicherungen
        FOREIGN KEY (VersicherungID)
        REFERENCES Versicherungen(VersicherungID),

    CONSTRAINT FK_Patienten_Zimmer
        FOREIGN KEY (ZimmerID)
        REFERENCES Zimmer(ZimmerID)
);


/* ============================================================
   AUFENTHALT
   ============================================================ */

/* Aufenthalte */
CREATE TABLE Aufenthalte (
    AufenthaltID INT IDENTITY(1,1) NOT NULL,
    PatientID INT NOT NULL,
    StationID INT NOT NULL,
    AufnahmeDatum DATE NOT NULL,
    EntlassungsDatum DATE NULL,
    Status VARCHAR(20) NOT NULL,

    CONSTRAINT PK_Aufenthalte
        PRIMARY KEY (AufenthaltID),

    CONSTRAINT FK_Aufenthalte_Patienten
        FOREIGN KEY (PatientID)
        REFERENCES Patienten(PatientID),

    CONSTRAINT FK_Aufenthalte_Stationen
        FOREIGN KEY (StationID)
        REFERENCES Stationen(StationID),

    CONSTRAINT CK_Aufenthalte_Status
        CHECK (Status IN ('aktiv', 'abgeschlossen'))
);


/* Stationseinsatz des Pflegepersonals */
CREATE TABLE Stationseinsatz (
    EinsatzID INT IDENTITY(1,1) NOT NULL,
    PflegekraftID INT NOT NULL,
    StationID INT NOT NULL,
    Datum DATE NOT NULL,
    Schicht VARCHAR(20) NOT NULL,

    CONSTRAINT PK_Stationseinsatz
        PRIMARY KEY (EinsatzID),

    CONSTRAINT FK_Stationseinsatz_Pflegepersonal
        FOREIGN KEY (PflegekraftID)
        REFERENCES Pflegepersonal(PersonalID),

    CONSTRAINT FK_Stationseinsatz_Stationen
        FOREIGN KEY (StationID)
        REFERENCES Stationen(StationID),

    CONSTRAINT CK_Stationseinsatz_Schicht
        CHECK (Schicht IN ('Frühdienst', 'Spätdienst', 'Nachtdienst'))
);


/* ============================================================
   BEHANDLUNGSMANAGEMENT
   ============================================================ */

/* Termine */
CREATE TABLE Termine (
    TerminID INT IDENTITY(1,1) NOT NULL,
    PatientID INT NOT NULL,
    ArztID INT NOT NULL,
    TerminDatum DATETIME2 NOT NULL,
    Status VARCHAR(20) NOT NULL,

    CONSTRAINT PK_Termine
        PRIMARY KEY (TerminID),

    CONSTRAINT FK_Termine_Patienten
        FOREIGN KEY (PatientID)
        REFERENCES Patienten(PatientID),

    CONSTRAINT FK_Termine_Aerzte
        FOREIGN KEY (ArztID)
        REFERENCES Aerzte(ArztID),

    CONSTRAINT CK_Termine_Status
        CHECK (Status IN ('geplant', 'durchgeführt', 'abgesagt'))
);


/* Behandlungen */
CREATE TABLE Behandlungen (
    BehandlungID INT IDENTITY(1,1) NOT NULL,
    PatientID INT NOT NULL,
    ArztID INT NOT NULL,
    Beschreibung VARCHAR(1000) NULL,
    Datum DATETIME2 NOT NULL,

    CONSTRAINT PK_Behandlungen
        PRIMARY KEY (BehandlungID),

    CONSTRAINT FK_Behandlungen_Patienten
        FOREIGN KEY (PatientID)
        REFERENCES Patienten(PatientID),

    CONSTRAINT FK_Behandlungen_Aerzte
        FOREIGN KEY (ArztID)
        REFERENCES Aerzte(ArztID)
);


/* Medikamente */
CREATE TABLE Medikamente (
    MedikamentID INT IDENTITY(1,1) NOT NULL,
    Name VARCHAR(200) NOT NULL,
    Beschreibung VARCHAR(1000) NULL,
    PZN VARCHAR(20) NULL,

    CONSTRAINT PK_Medikamente
        PRIMARY KEY (MedikamentID)
);


/* Medikamentenverordnungen */
CREATE TABLE Medikamentenverordnungen (
    VerordnungID INT IDENTITY(1,1) NOT NULL,
    BehandlungID INT NOT NULL,
    MedikamentID INT NOT NULL,
    Dosierung VARCHAR(100) NOT NULL,
    StartDatum DATE NOT NULL,
    EndDatum DATE NULL,

    CONSTRAINT PK_Medikamentenverordnungen
        PRIMARY KEY (VerordnungID),

    CONSTRAINT FK_Medikamentenverordnungen_Behandlungen
        FOREIGN KEY (BehandlungID)
        REFERENCES Behandlungen(BehandlungID),

    CONSTRAINT FK_Medikamentenverordnungen_Medikamente
        FOREIGN KEY (MedikamentID)
        REFERENCES Medikamente(MedikamentID)
);


/* ============================================================
   DIAGNOSEN
   ============================================================ */

/* Diagnosen */
CREATE TABLE Diagnosen (
    DiagnoseID INT IDENTITY(1,1) NOT NULL,
    Bezeichnung VARCHAR(200) NOT NULL,
    ICDCode VARCHAR(20) NOT NULL,

    CONSTRAINT PK_Diagnosen
        PRIMARY KEY (DiagnoseID)
);


/* Zuordnung Behandlung <-> Diagnose */
CREATE TABLE Behandlungsdiagnosen (
    BehandlungID INT NOT NULL,
    DiagnoseID INT NOT NULL,

    CONSTRAINT PK_Behandlungsdiagnosen
        PRIMARY KEY (BehandlungID, DiagnoseID),

    CONSTRAINT FK_Behandlungsdiagnosen_Behandlungen
        FOREIGN KEY (BehandlungID)
        REFERENCES Behandlungen(BehandlungID),

    CONSTRAINT FK_Behandlungsdiagnosen_Diagnosen
        FOREIGN KEY (DiagnoseID)
        REFERENCES Diagnosen(DiagnoseID)
);


