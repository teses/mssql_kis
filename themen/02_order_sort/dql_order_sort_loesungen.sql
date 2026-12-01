USE KrankenhausDB;
GO

/* ============================================================
   ORDER BY: Lösungen zum Sortieren in MS SQL Server

   Musterlösungen zu den zehn Aufgaben in dql_order_sort_aufgaben.sql.
   Unter jeder Aufgabenstellung steht eine kommentierte Lösung.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.
   ============================================================ */


/* Aufgabe 1: Medikamente alphabetisch sortieren
   Zeige MedikamentID und Name aus dbo.Medikamente.
   Sortiere nach Name aufsteigend.
   Bei gleichem Namen soll MedikamentID aufsteigend entscheiden.
*/

-- ASC sortiert die Namen aufsteigend.
-- MedikamentID macht die Reihenfolge bei gleichen Namen eindeutig.
SELECT
    MedikamentID,
    Name
FROM dbo.Medikamente
ORDER BY Name ASC, MedikamentID ASC;


/* Aufgabe 2: Neueste Behandlungen zuerst
   Zeige BehandlungID, PatientID, Beschreibung und Datum
   aus dbo.Behandlungen.
   Sortiere nach Datum absteigend.
   Bei gleichem Datum soll BehandlungID aufsteigend entscheiden.
*/

-- DESC stellt das neueste Behandlungsdatum an den Anfang.
-- Die BehandlungID wird unabhängig davon aufsteigend sortiert.
SELECT
    BehandlungID,
    PatientID,
    Beschreibung,
    Datum
FROM dbo.Behandlungen
ORDER BY Datum DESC, BehandlungID ASC;


/* Aufgabe 3: Ärzte nach Nachname und Vorname sortieren
   Zeige ArztID, Nachname und Vorname aus dbo.Aerzte.
   Sortiere zuerst nach Nachname, dann nach Vorname aufsteigend.
   Bei gleichen vollständigen Namen soll ArztID aufsteigend entscheiden.
*/

-- Mehrere Sortierspalten werden von links nach rechts angewendet.
-- Vorname entscheidet nur bei gleichem Nachnamen; danach gilt ArztID.
SELECT
    ArztID,
    Nachname,
    Vorname
FROM dbo.Aerzte
ORDER BY Nachname ASC, Vorname ASC, ArztID ASC;


/* Aufgabe 4: Aufnahmen innerhalb jeder Station sortieren
   Zeige AufenthaltID, StationID, PatientID und AufnahmeDatum
   aus dbo.Aufenthalte.
   Sortiere nach StationID aufsteigend.
   Innerhalb jeder Station soll das neueste AufnahmeDatum zuerst stehen.
   Bei gleicher Station und gleichem Datum gilt AufenthaltID aufsteigend.
*/

-- Die Stationen bleiben aufsteigend sortiert.
-- DESC gilt nur für AufnahmeDatum und zeigt je Station die neueste Aufnahme zuerst.
SELECT
    AufenthaltID,
    StationID,
    PatientID,
    AufnahmeDatum
FROM dbo.Aufenthalte
ORDER BY StationID ASC, AufnahmeDatum DESC, AufenthaltID ASC;


/* Aufgabe 5: Durchgeführte Termine filtern und sortieren
   Zeige TerminID, PatientID, TerminDatum und Status aus dbo.Termine.
   Berücksichtige nur Termine mit Status 'durchgeführt'.
   Sortiere nach TerminDatum absteigend.
   Bei gleichem Datum soll TerminID absteigend entscheiden.
*/

-- WHERE beschränkt die Ergebnismenge auf durchgeführte Termine.
-- ORDER BY sortiert diese Treffer nach Datum und ID absteigend.
SELECT
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
WHERE Status = N'durchgeführt'
ORDER BY TerminDatum DESC, TerminID DESC;


/* Aufgabe 6: NULL bei der Standardsortierung
   Zeige PersonalID, Nachname, Vorname und Qualifikation
   aus dbo.Pflegepersonal.
   Sortiere nach Qualifikation aufsteigend.
   Bei gleicher Qualifikation sortiere nach Nachname, Vorname
   und PersonalID, jeweils aufsteigend.
   Zusatzfrage: Wo stehen NULL-Werte bei ASC und bei DESC?
*/

-- Bei ASC stehen NULL-Werte in SQL Server vor vorhandenen Qualifikationen.
-- Bei gleicher Qualifikation sorgen Name und PersonalID für die weitere Reihenfolge.
SELECT
    PersonalID,
    Nachname,
    Vorname,
    Qualifikation
FROM dbo.Pflegepersonal
ORDER BY Qualifikation ASC, Nachname ASC, Vorname ASC, PersonalID ASC;

-- Zusatzfrage: NULL steht bei ASC zuerst und bei DESC zuletzt.


/* Aufgabe 7: Fehlende Qualifikationen ans Ende setzen
   Zeige PersonalID, Nachname, Vorname und Qualifikation
   aus dbo.Pflegepersonal.
   Sortiere vorhandene Qualifikationen alphabetisch aufsteigend.
   Zeilen mit Qualifikation IS NULL sollen am Ende stehen.
   Bei gleicher Qualifikation sortiere nach Nachname, Vorname
   und PersonalID, jeweils aufsteigend.
   Verwende CASE in ORDER BY.
*/

-- CASE bildet zwei Sortiergruppen: vorhandene Qualifikation = 0, NULL = 1.
-- Danach gelten Qualifikation, Namen und PersonalID innerhalb dieser Gruppen.
SELECT
    PersonalID,
    Nachname,
    Vorname,
    Qualifikation
FROM dbo.Pflegepersonal
ORDER BY
    CASE WHEN Qualifikation IS NULL THEN 1 ELSE 0 END ASC,
    Qualifikation ASC,
    Nachname ASC,
    Vorname ASC,
    PersonalID ASC;


/* Aufgabe 8: Eine eigene Reihenfolge für Schichten
   Zeige EinsatzID, PflegekraftID, Datum und Schicht
   aus dbo.Stationseinsatz.
   Sortiere in dieser Reihenfolge: Frühdienst, Spätdienst, Nachtdienst.
   Andere Schichtwerte sollen danach folgen.
   Innerhalb einer Schicht soll das neueste Datum zuerst stehen.
   Bei gleicher Schicht und gleichem Datum gilt EinsatzID aufsteigend.
   Verwende CASE in ORDER BY.
*/

-- Die Sortierzahlen legen die gewünschte Schichtfolge fest.
-- ELSE ordnet andere Werte hinter den drei bekannten Schichten ein.
-- Danach wird innerhalb der Schicht nach Datum absteigend sortiert.
SELECT
    EinsatzID,
    PflegekraftID,
    Datum,
    Schicht
FROM dbo.Stationseinsatz
ORDER BY
    CASE Schicht
        WHEN N'Frühdienst' THEN 1
        WHEN N'Spätdienst' THEN 2
        WHEN N'Nachtdienst' THEN 3
        ELSE 4
    END ASC,
    Datum DESC,
    EinsatzID ASC;


/* Aufgabe 9: Nach einem berechneten Geburtsjahr sortieren
   Zeige PatientID, Nachname und Vorname aus dbo.Patienten.
   Berechne zusätzlich mit YEAR(Geburtsdatum) das Geburtsjahr
   und nenne die Ausgabespalte Geburtsjahr.
   Sortiere über diesen Alias nach Geburtsjahr aufsteigend.
   Innerhalb eines Jahrgangs sortiere nach Nachname, Vorname
   und PatientID, jeweils aufsteigend.
*/

-- YEAR liefert das Jahr aus dem Geburtsdatum.
-- ORDER BY darf den Alias Geburtsjahr verwenden; frühere Jahrgänge stehen zuerst.
SELECT
    PatientID,
    Nachname,
    Vorname,
    YEAR(Geburtsdatum) AS Geburtsjahr
FROM dbo.Patienten
ORDER BY Geburtsjahr ASC, Nachname ASC, Vorname ASC, PatientID ASC;


/* Aufgabe 10: Die fünf frühesten geplanten Termine auswählen
   Zeige TerminID, PatientID, TerminDatum und Status aus dbo.Termine.
   Berücksichtige nur Termine mit Status 'geplant'.
   Gib mit TOP höchstens fünf Termine aus.
   Die frühesten Termine sollen zuerst stehen.
   Bei gleichem Datum soll TerminID aufsteigend entscheiden.
   Ein Filter auf das heutige Datum ist nicht erforderlich.
*/

-- WHERE wählt geplante Termine; ORDER BY legt ihre zeitliche Reihenfolge fest.
-- TOP (5) liefert daraus höchstens die ersten fünf Zeilen.
-- TerminID löst Gleichstände beim TerminDatum auf.
SELECT TOP (5)
    TerminID,
    PatientID,
    TerminDatum,
    Status
FROM dbo.Termine
WHERE Status = N'geplant'
ORDER BY TerminDatum ASC, TerminID ASC;
