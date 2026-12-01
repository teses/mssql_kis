USE KrankenhausDB;
GO

/* ============================================================
   Datumsfunktionen in MS SQL Server: Lösungen

   Musterlösungen zu den sechs Aufgaben in
   dql_datumsfunktionen_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.
   GETDATE() liefert Datum und Uhrzeit des Datenbankservers.
   Zeitabhängige Filter können bei älteren Testdaten leer bleiben.
   ============================================================ */


/* Aufgabe 1: Patienten mit Geburtstag im aktuellen Monat */

-- Geburtsmonat mit dem aktuellen Monat vergleichen und nach Geburtstag sortieren.
SELECT
    PatientID,
    Vorname,
    Nachname,
    Geburtsdatum
FROM dbo.Patienten
WHERE MONTH(Geburtsdatum) = MONTH(GETDATE())
ORDER BY DAY(Geburtsdatum) ASC;


/* Aufgabe 2: Patienten nach Geburtsjahr filtern */

-- Geburtsjahr auslesen und auf Patienten mit Geburtsjahr vor 1980 filtern.
SELECT
    Vorname,
    Nachname,
    Geburtsdatum,
    YEAR(Geburtsdatum) AS Geburtsjahr
FROM dbo.Patienten
WHERE YEAR(Geburtsdatum) < 1980
ORDER BY Geburtsdatum ASC;


/* Aufgabe 3: Aufenthalte von mindestens zehn Tagen */

-- Nur Aufenthalte mit Entlassungsdatum und mindestens zehn Tagen Dauer anzeigen.
-- Im WHERE wird die Berechnung wiederholt, da der SELECT-Alias dort nicht gilt.
SELECT
    AufenthaltID,
    PatientID,
    AufnahmeDatum,
    EntlassungsDatum,
    DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum) AS Aufenthaltstage
FROM dbo.Aufenthalte
WHERE EntlassungsDatum IS NOT NULL
  AND DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum) >= 10
ORDER BY Aufenthaltstage DESC;


/* Aufgabe 4: Bisherige Dauer aktiver Aufenthalte */

-- Für aktive Aufenthalte ohne Entlassung die Tage bis heute berechnen.
-- CAST entfernt die Uhrzeit aus dem aktuellen Serverdatum.
SELECT
    AufenthaltID,
    PatientID,
    AufnahmeDatum,
    DATEDIFF(DAY, AufnahmeDatum, CAST(GETDATE() AS DATE)) AS BisherigeTage
FROM dbo.Aufenthalte
WHERE Status = 'aktiv'
  AND EntlassungsDatum IS NULL
ORDER BY BisherigeTage DESC;


/* Aufgabe 5: Geplante Termine der kommenden 30 Tage */

-- Ab jetzt bis in 30 Tagen filtern; die obere Grenze ist ausgeschlossen.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
WHERE Status = 'geplant'
  AND TerminDatum >= GETDATE()
  AND TerminDatum < DATEADD(DAY, 30, GETDATE())
ORDER BY TerminDatum ASC;


/* Aufgabe 6: Termine am Vormittag */

-- Stunden von 0 bis 11 auswählen; Termine ab 12:00 Uhr werden ausgeschlossen.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    DATEPART(HOUR, TerminDatum) AS TerminStunde
FROM dbo.Termine
WHERE DATEPART(HOUR, TerminDatum) < 12
ORDER BY TerminDatum ASC;
