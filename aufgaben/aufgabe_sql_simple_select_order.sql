USE KrankenhausDB;
GO
 
/* ============================================================
   SQL-Übungsaufgaben: Tabellen kennenlernen: SELECT und ORDER BY

   Ziel: Tabellen kennenlernen, Spalten auswählen, filtern und sortieren.
   Schreibe deine Lösung jeweils unter die passende Aufgabe.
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


/* Aufgabe 2: Ärzte
   Zeige nur Vorname und Nachname aus dbo.Aerzte.
   Sortiere zuerst nach Nachname und anschließend nach Vorname aufsteigend.
*/


/* Aufgabe 3: Pflegepersonal
   Zeige PersonalID, Vorname, Nachname und Qualifikation aus dbo.Pflegepersonal.
*/


/* Aufgabe 4: Versicherungen
   Zeige VersicherungID und Name aus dbo.Versicherungen.
   Sortiere alphabetisch nach Name.
*/


/* Aufgabe 5: Abteilungen
   Zeige AbteilungID und Name aus dbo.Abteilungen.
   Sortiere nach AbteilungID aufsteigend.
*/


/* Aufgabe 6: Stationen
   Zeige StationID, AbteilungID, Name und Beschreibung aus dbo.Stationen.
*/


/* Aufgabe 7: Zimmer
   Zeige ZimmerNr, StationID, Etage und Zimmertyp aus dbo.Zimmer.
   Sortiere zuerst nach StationID und anschließend nach ZimmerNr.
*/


/* Aufgabe 8: Aufenthalte
   Zeige PatientID, StationID, AufnahmeDatum, EntlassungsDatum und Status
   aus dbo.Aufenthalte. Sortiere nach AufnahmeDatum absteigend.
*/


/* Aufgabe 9: Stationseinsätze
   Zeige PflegekraftID, StationID, Datum und Schicht aus dbo.Stationseinsatz.
   Sortiere nach Datum absteigend und danach nach PflegekraftID aufsteigend.
*/


/* Aufgabe 10: Termine
   Zeige TerminID, PatientID, ArztID, TerminDatum und Status aus dbo.Termine.
   Sortiere nach TerminDatum aufsteigend.
*/


/* Aufgabe 11: Behandlungen
   Zeige BehandlungID, PatientID, ArztID, Beschreibung und Datum
   aus dbo.Behandlungen. Sortiere nach Datum absteigend.
*/


/* Aufgabe 12: Medikamente
   Zeige Name, Beschreibung und PZN aus dbo.Medikamente.
   Sortiere alphabetisch nach Name.
*/


/* Aufgabe 13: Medikamentenverordnungen
   Zeige BehandlungID, MedikamentID, Dosierung, StartDatum und EndDatum
   aus dbo.Medikamentenverordnungen.
*/


/* Aufgabe 14: Diagnosen
   Zeige DiagnoseID, Bezeichnung und ICDCode aus dbo.Diagnosen.
   Sortiere nach ICDCode und danach nach Bezeichnung aufsteigend.
*/


/* Aufgabe 15: Behandlungsdiagnosen
   Zeige BehandlungID und DiagnoseID aus dbo.Behandlungsdiagnosen.
   Sortiere zuerst nach BehandlungID und danach nach DiagnoseID.
*/
