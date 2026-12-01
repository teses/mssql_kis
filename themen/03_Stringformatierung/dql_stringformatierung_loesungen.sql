USE KrankenhausDB;
GO

/* ============================================================
   Stringformatierung in MS SQL Server: Lösungen

   Musterlösungen zu den zehn Aufgaben in
   dql_stringformatierung_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.
   TRIM und CONCAT_WS benötigen SQL Server 2017 oder neuer.
   ============================================================ */


/* Aufgabe 1: Anzeigenamen formatieren */

-- Die Schreibweise vor dem Zusammensetzen der Namen umwandeln.
SELECT
    PatientID,
    Vorname,
    Nachname,
    CONCAT(UPPER(Nachname), N', ', LOWER(Vorname)) AS Anzeigename
FROM dbo.Patienten
ORDER BY Nachname ASC, Vorname ASC;


/* Aufgabe 2: Personalinformationen mit Trennzeichen */

-- CONCAT_WS verbindet den vollständigen Namen mit der Qualifikation.
-- Bei NULL wird die Qualifikation samt Trennzeichen übersprungen.
-- Ein leerer Text ('') wird nicht übersprungen.
SELECT
    PersonalID,
    Qualifikation,
    CONCAT_WS(N' - ', CONCAT(Vorname, N' ', Nachname), Qualifikation) AS Personalinfo
FROM dbo.Pflegepersonal
ORDER BY Nachname ASC, Vorname ASC;


/* Aufgabe 3: Diagnosecodes zerlegen und filtern */

-- LEFT prüft zugleich den Anfangsbuchstaben im Filter.
-- SUBSTRING liest hier genau ein Zeichen ab Position 2.
SELECT
    DiagnoseID,
    Bezeichnung,
    ICDCode,
    LEFT(ICDCode, 1) AS Anfangsbuchstabe,
    RIGHT(ICDCode, 2) AS LetzteZweiZeichen,
    SUBSTRING(ICDCode, 2, 1) AS ZweitesZeichen
FROM dbo.Diagnosen
WHERE LEFT(ICDCode, 1) = N'I'
ORDER BY ICDCode ASC;


/* Aufgabe 4: Namenslängen vergleichen */

-- LEN ignoriert abschließende Leerzeichen, DATALENGTH berücksichtigt sie.
-- Bytes sind keine Zeichenzahl; der Datentyp und die Codierung spielen mit.
-- Die Berechnung wird im WHERE wiederholt, da der SELECT-Alias dort nicht gilt.
SELECT
    PatientID,
    Nachname,
    LEN(Nachname) AS Zeichenanzahl,
    DATALENGTH(Nachname) AS Bytes 
FROM dbo.Patienten
WHERE LEN(Nachname) >= 8
ORDER BY Zeichenanzahl DESC, Nachname ASC;

 


/* Aufgabe 6: Stationsbezeichnungen kürzen */

-- Das Leerzeichen nach Station mit ersetzen, damit kein Restabstand bleibt.
SELECT
    StationID,
    Name,
    REPLACE(Name, N'Station ', N'ST-') AS Kurzbezeichnung
FROM dbo.Stationen
ORDER BY StationID ASC;


/* Aufgabe 7: PZN mit Trennzeichen anzeigen */

-- Vor Position 5 ein Leerzeichen einfügen; Löschlänge 0 erhält alle Zeichen.
-- Nur vorhandene PZN mit acht Zeichen auswählen.
SELECT
    MedikamentID,
    Name,
    PZN,
    STUFF(PZN, 5, 0, N' ') AS PznMitLeerzeichen
FROM dbo.Medikamente
WHERE PZN IS NOT NULL
  AND LEN(PZN) = 8
ORDER BY MedikamentID ASC;


/* Aufgabe 8: Stationsnummer aus dem Namen auslesen */

-- Direkt hinter dem ersten Bindestrich beginnen; LEN reicht bis zum Textende.
-- Ohne Bindestrich ist CHARINDEX 0: Der Ausschnitt beginnt dann bei Position 1.
SELECT
    StationID,
    Name,
    CHARINDEX(N'-', Name) AS PositionBindestrich,
    SUBSTRING(Name, CHARINDEX(N'-', Name) + 1, LEN(Name)) AS Stationsnummer
FROM dbo.Stationen
ORDER BY StationID ASC;


/* Aufgabe 9: Arztkennungen mit führenden Nullen */

-- CAST macht die ID zu Text; REPLICATE liefert zehn führende Nullen.
-- RIGHT behält zehn Zeichen und damit alle Ziffern einer positiven INT-ID.
SELECT
    ArztID,
    Vorname,
    Nachname,
    CONCAT(
        N'ARZT-',
        RIGHT(REPLICATE('0', 10) + CAST(ArztID AS VARCHAR(10)), 10)
    ) AS Arztkennung
FROM dbo.Aerzte
ORDER BY ArztID ASC;


/* Aufgabe 10: Termininformationen formatieren */

-- 000000 ergänzt führende Nullen; größere Zahlen werden nicht abgeschnitten.
-- CONVERT-Stil 104 liefert das deutsche Datum; FORMAT ergänzt die Uhrzeit.
-- Nach dem ursprünglichen Datumswert sortieren, damit die Reihenfolge zeitlich stimmt.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    FORMAT(TerminID, '000000', 'de-DE') AS Terminnummer,
    CONVERT(VARCHAR(10), TerminDatum, 104) AS TerminDatumDeutsch,
    FORMAT(TerminDatum, 'dd.MM.yyyy', 'de-DE') + ' um '+ FORMAT(TerminDatum, 'HH:mm', 'de-DE') + ' Uhr'AS TerminText
FROM dbo.Termine
ORDER BY TerminDatum ASC, TerminID ASC;