USE KrankenhausDB;
GO

/* ============================================================
   SQL-Übungsaufgaben mit Lösungen: Tabellen kennenlernen: SELECT und ORDER BY

   Ziel: Tabellen kennenlernen, Spalten auswählen, filtern und sortieren.
   Unter jeder Aufgabenstellung steht eine kommentierte Musterlösung.
   Alle Aufgaben verwenden genau eine Tabelle; JOINs sind nicht nötig.
   Daten nur lesen: keine INSERT-, UPDATE- oder DELETE-Anweisungen.

   Die Tabellennamen entsprechen dem DDL der KrankenhausDB.
   ============================================================ */

/* ============================================================
   1. Tabellen kennenlernen: SELECT und ORDER BY
   ============================================================ */

/* Aufgabe 1: Patienten
   Zeige alle Spalten und alle Datensätze aus dbo.Patienten.
*/

-- Lösung: Alle Spalten der Patiententabelle anzeigen.
SELECT *
FROM dbo.Patienten;



/* Aufgabe 2: Ärzte
   Zeige nur Vorname und Nachname aus dbo.Aerzte.
   Sortiere zuerst nach Nachname und anschließend nach Vorname aufsteigend.
*/

-- Lösung: Mehrere Sortierspalten werden von links nach rechts angewendet.
SELECT Vorname, Nachname
FROM dbo.Aerzte
ORDER BY Nachname ASC, Vorname ASC;



/* Aufgabe 3: Pflegepersonal
   Zeige PersonalID, Vorname, Nachname und Qualifikation aus dbo.Pflegepersonal.
*/

-- Lösung: Nur die geforderten Personalspalten auswählen.
SELECT PersonalID, Vorname, Nachname, Qualifikation
FROM dbo.Pflegepersonal;



/* Aufgabe 4: Versicherungen
   Zeige VersicherungID und Name aus dbo.Versicherungen.
   Sortiere alphabetisch nach Name.
*/

-- Lösung: Krankenkassen alphabetisch sortieren.
SELECT VersicherungID, Name
FROM dbo.Versicherungen
ORDER BY Name ASC;



/* Aufgabe 5: Abteilungen
   Zeige AbteilungID und Name aus dbo.Abteilungen.
   Sortiere nach AbteilungID aufsteigend.
*/

-- Lösung: Abteilungen nach ihrer ID sortieren.
SELECT AbteilungID, Name
FROM dbo.Abteilungen
ORDER BY AbteilungID ASC;



/* Aufgabe 6: Stationen
   Zeige StationID, AbteilungID, Name und Beschreibung aus dbo.Stationen.
*/

-- Lösung: Stationsdaten und zugehörige Abteilungs-ID anzeigen.
SELECT StationID, AbteilungID, Name, Beschreibung
FROM dbo.Stationen;



/* Aufgabe 7: Zimmer
   Zeige ZimmerNr, StationID, Etage und Zimmertyp aus dbo.Zimmer.
   Sortiere zuerst nach StationID und anschließend nach ZimmerNr.
*/

-- Lösung: Innerhalb jeder Station nach Zimmernummer sortieren.
SELECT ZimmerNr, StationID, Etage, Zimmertyp
FROM dbo.Zimmer
ORDER BY StationID ASC, ZimmerNr ASC;



/* Aufgabe 8: Aufenthalte
   Zeige PatientID, StationID, AufnahmeDatum, EntlassungsDatum und Status
   aus dbo.Aufenthalte. Sortiere nach AufnahmeDatum absteigend.
*/

-- Lösung: DESC zeigt die neuesten Aufnahmen zuerst.
SELECT PatientID, StationID, AufnahmeDatum, EntlassungsDatum, Status
FROM dbo.Aufenthalte
ORDER BY AufnahmeDatum DESC;



/* Aufgabe 9: Stationseinsätze
   Zeige PflegekraftID, StationID, Datum und Schicht aus dbo.Stationseinsatz.
   Sortiere nach Datum absteigend und danach nach PflegekraftID aufsteigend.
*/

-- Lösung: Neueste Einsatztage zuerst, innerhalb eines Tages nach Pflegekraft sortieren.
SELECT PflegekraftID, StationID, Datum, Schicht
FROM dbo.Stationseinsatz
ORDER BY Datum DESC, PflegekraftID ASC;



/* Aufgabe 10: Termine
   Zeige TerminID, PatientID, ArztID, TerminDatum und Status aus dbo.Termine.
   Sortiere nach TerminDatum aufsteigend.
*/

-- Lösung: Termine chronologisch anzeigen.
SELECT TerminID, PatientID, ArztID, TerminDatum, Status
FROM dbo.Termine
ORDER BY TerminDatum ASC;



/* Aufgabe 11: Behandlungen
   Zeige BehandlungID, PatientID, ArztID, Beschreibung und Datum
   aus dbo.Behandlungen. Sortiere nach Datum absteigend.
*/

-- Lösung: Neueste Behandlungen zuerst anzeigen.
SELECT BehandlungID, PatientID, ArztID, Beschreibung, Datum
FROM dbo.Behandlungen
ORDER BY Datum DESC;



/* Aufgabe 12: Medikamente
   Zeige Name, Beschreibung und PZN aus dbo.Medikamente.
   Sortiere alphabetisch nach Name.
*/

-- Lösung: Medikamentendaten alphabetisch anzeigen.
SELECT Name, Beschreibung, PZN
FROM dbo.Medikamente
ORDER BY Name ASC;



/* Aufgabe 13: Medikamentenverordnungen
   Zeige BehandlungID, MedikamentID, Dosierung, StartDatum und EndDatum
   aus dbo.Medikamentenverordnungen.
*/

-- Lösung: Verordnungen einschließlich Dosierung und Zeitraum anzeigen.
SELECT BehandlungID, MedikamentID, Dosierung, StartDatum, EndDatum
FROM dbo.Medikamentenverordnungen;



/* Aufgabe 14: Diagnosen
   Zeige DiagnoseID, Bezeichnung und ICDCode aus dbo.Diagnosen.
   Sortiere nach ICDCode und danach nach Bezeichnung aufsteigend.
*/

-- Lösung: Innerhalb eines ICD-Codes nach Bezeichnung sortieren.
SELECT DiagnoseID, Bezeichnung, ICDCode
FROM dbo.Diagnosen
ORDER BY ICDCode ASC, Bezeichnung ASC;



/* Aufgabe 15: Behandlungsdiagnosen
   Zeige BehandlungID und DiagnoseID aus dbo.Behandlungsdiagnosen.
   Sortiere zuerst nach BehandlungID und danach nach DiagnoseID.
*/

-- Lösung: Die Zuordnungen nach Behandlung und Diagnose sortieren.
SELECT BehandlungID, DiagnoseID
FROM dbo.Behandlungsdiagnosen
ORDER BY BehandlungID ASC, DiagnoseID ASC;

