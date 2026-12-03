

# CREATE TABLE in MSSQL

## Allgemeine Syntax
```
CREATE TABLE Tabellenname (
    Spaltenname Datentyp [Constraint],
    Spaltenname Datentyp [Constraint],
    Spaltenname Datentyp [Constraint]
);
```

## Tabellen Schlüsselwörter

| Schlüsselwort	| Bedeutung | Wo sind die Infos? |
| -------------- | ------------------- | ---- |
| PRIMARY KEY | Definiert einen Primärschlüssel | INFORMATION_SCHEMA.TABLE_CONSTRAINTS
| FOREIGN KEY | Definiert einen Fremdschlüssel | INFORMATION_SCHEMA.TABLE_CONSTRAINTS
| NOT NULL | Ein Wert muss vorhanden sein |
| NULL | Ein fehlender Wert ist erlaubt |
| UNIQUE | Verhindert doppelte Werte | INFORMATION_SCHEMA.TABLE_CONSTRAINTS
| DEFAULT | Definiert einen Standardwert |
| CHECK | Überprüft eine Bedingung | INFORMATION_SCHEMA.TABLE_CONSTRAINTS
| IDENTITY | Automatische Nummerierung |
| CONSTRAINT | Ermöglicht die Benennung einer Einschränkung |
| AS | Definiert eine berechnete Spalte |


## PRIMARY KEY – Primärschlüssel

Ein Primärschlüssel identifiziert jeden Datensatz eindeutig.

```SQL
CREATE TABLE dbo.Patienten (
    PatientID INT PRIMARY KEY,
    Vorname NVARCHAR(50),
    Nachname NVARCHAR(50),
    Geburtsdatum DATE
);
```

Variante 2

Die zweite Variante ist insbesondere bei größeren Datenbankmodellen empfehlenswert, da der Constraint einen aussagekräftigen Namen erhält.

```SQL
CREATE TABLE dbo.Patienten (
    PatientID INT,
    Vorname NVARCHAR(50),
    Nachname NVARCHAR(50),
    Geburtsdatum DATE,

    CONSTRAINT PK_Patienten PRIMARY KEY (PatientID)
);
```

## IDENTITY – Automatische Nummerierung

`IDENTITY` entspricht funktional weitgehend dem `AUTO_INCREMENT` in MySQL.

```SQL
CREATE TABLE dbo.Patienten (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    Vorname NVARCHAR(50),
    Nachname NVARCHAR(50)
);
```

Syntax 

```SQL
IDENTITY(Startwert, Schrittweite)
```

## `NOT NULL` und `NULL`

Mit `NOT NULL` wird eine Spalte zum Pflichtfeld. Mit `NULL` wird ausdrücklich erlaubt, dass ein Wert fehlt.

## DEFAULT – Standardwerte

```SQL
CREATE TABLE dbo.Patienten (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    Vorname NVARCHAR(50) NOT NULL,
    Nachname NVARCHAR(50) NOT NULL,
    Aktiv BIT NOT NULL DEFAULT 1,
    ErstelltAm DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Land NVARCHAR(50) NOT NULL DEFAULT N'Deutschland'
);
```

Ein Standardwert kann auch als benannter Constraint definiert werden:

```SQL
Aktiv BIT NOT NULL
    CONSTRAINT DF_Patienten_Aktiv DEFAULT 1
```

## UNIQUE – Eindeutige Werte

Mit UNIQUE wird verhindert, dass ein Wert mehrfach in einer Spalte beziehungsweise Spaltenkombination vorkommt.

```SQL
CREATE TABLE dbo.Mitarbeiter (
    MitarbeiterID INT IDENTITY(1,1) PRIMARY KEY,
    Personalnummer VARCHAR(20) NOT NULL UNIQUE,
    Vorname NVARCHAR(50) NOT NULL,
    Nachname NVARCHAR(50) NOT NULL,
    Email NVARCHAR(255) NOT NULL UNIQUE
);
```

### Als CONSTRAINT

```SQL
CREATE TABLE dbo.Mitarbeiter (
    MitarbeiterID INT IDENTITY(1,1) PRIMARY KEY,
    Personalnummer VARCHAR(20) NOT NULL,
    Vorname NVARCHAR(50) NOT NULL,
    Nachname NVARCHAR(50) NOT NULL,
    Email NVARCHAR(255) NOT NULL UNIQUE

    CONSTRAINT UQ_Rechnungspositionen_Rechnung_Position
            UNIQUE (RechnungID, Positionsnummer),
);
```


## CHECK – Werte überprüfen

Mit einem CHECK-Constraint können erlaubte Werte und Wertebereiche definiert werden.

```SQL
CREATE TABLE dbo.Produkte (
    ProduktID INT IDENTITY(1,1) PRIMARY KEY,
    Bezeichnung NVARCHAR(100) NOT NULL,
    Preis DECIMAL(10,2) NOT NULL CHECK (Preis >= 0),
    Bestand INT NOT NULL CHECK (Bestand >= 0),
    Rabatt DECIMAL(5,2) NOT NULL CHECK (Rabatt BETWEEN 0 AND 100)
);
```

### CHECK als Alternative zu ENUM

Microsoft SQL Server besitzt keinen eigenen ENUM-Datentyp wie MySQL. Ein ähnliches Verhalten lässt sich mit CHECK realisieren.

```SQL
CREATE TABLE dbo.Termine (
    TerminID INT IDENTITY(1,1) PRIMARY KEY,
    TerminDatum DATETIME2 NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT N'geplant',

    CONSTRAINT CK_Termine_Status CHECK (
        Status IN (
            N'geplant',
            N'bestaetigt',
            N'abgeschlossen',
            N'storniert'
        )
    )
);
```

### Mehrere Spalten überprüfen

```SQL
CREATE TABLE dbo.Aufenthalte (
    AufenthaltID INT IDENTITY(1,1) PRIMARY KEY,
    AufnahmeDatum DATE NOT NULL,
    EntlassungsDatum DATE NULL,

    CONSTRAINT CK_Aufenthalte_Datum CHECK (
        EntlassungsDatum >= AufnahmeDatum
    )
);
```