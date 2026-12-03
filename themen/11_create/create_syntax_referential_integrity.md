
# Referenziell Integrität

## FOREIGN KEY – Fremdschlüssel

Ein Fremdschlüssel stellt eine Beziehung zwischen zwei Tabellen her und gewährleistet die referenzielle Integrität.

```SQL
CREATE TABLE dbo.Stationen (
    StationID INT IDENTITY(1,1) PRIMARY KEY,
    Bezeichnung NVARCHAR(100) NOT NULL
);

CREATE TABLE dbo.Zimmer (
    ZimmerID INT IDENTITY(1,1) PRIMARY KEY,
    Zimmernummer VARCHAR(10) NOT NULL,
    StationID INT NOT NULL,

    CONSTRAINT FK_Zimmer_Stationen
        FOREIGN KEY (StationID)
        REFERENCES dbo.Stationen (StationID)
);
```

## ON DELETE und ON UPDATE

Bei Fremdschlüsseln kann definiert werden, was passiert, wenn ein referenzierter Datensatz gelöscht oder dessen Schlüssel geändert wird.

```SQL 
CREATE TABLE dbo.Zimmer (
    ZimmerID INT IDENTITY(1,1) PRIMARY KEY,
    Zimmernummer VARCHAR(10) NOT NULL,
    StationID INT NOT NULL,

    CONSTRAINT FK_Zimmer_Stationen
        FOREIGN KEY (StationID)
        REFERENCES dbo.Stationen (StationID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
```

**Achtung:** Bei ON DELETE CASCADE werden beim Löschen einer Station auch alle zugehörigen Zimmer gelöscht. Bei SET NULL muss die Fremdschlüsselspalte NULL erlauben.

### Zusammengesetzter Primärschlüssel

Ein Primärschlüssel kann aus mehreren Spalten bestehen. Dies wird häufig bei Zwischentabellen einer n:m-Beziehung verwendet.

```SQL
CREATE TABLE dbo.PatientenDiagnosen (
    PatientID INT NOT NULL,
    DiagnoseID INT NOT NULL,
    DiagnoseDatum DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),

    CONSTRAINT PK_PatientenDiagnosen
        PRIMARY KEY (PatientID, DiagnoseID),

    CONSTRAINT FK_PatientenDiagnosen_Patienten
        FOREIGN KEY (PatientID)
        REFERENCES dbo.Patienten (PatientID),

    CONSTRAINT FK_PatientenDiagnosen_Diagnosen
        FOREIGN KEY (DiagnoseID)
        REFERENCES dbo.Diagnosen (DiagnoseID)
);
```
![alt text](mn_relation.jpg)


