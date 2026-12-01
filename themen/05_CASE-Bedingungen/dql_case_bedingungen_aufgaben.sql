USE KrankenhausDB;
GO

/* ============================================================
   CASE-Bedingungen in MS SQL Server: Aufgaben

   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Verwende nur SELECT-Abfragen. JOINs sind nicht erforderlich.
   Löse die Einteilungen und die eigene Sortierung mit CASE.
   Die Beispiele stehen in dql_case_bedingungen_beispiele.sql.
   ============================================================ */


/* Aufgabe 1: Aufenthaltsstatus als Text
   Zeige AufenthaltID, PatientID, AufnahmeDatum und Status.
   Ergänze eine Spalte StatusText mit folgender Zuordnung:
   - 'aktiv'         -> 'Laufender Aufenthalt'
   - 'abgeschlossen' -> 'Beendeter Aufenthalt'
   - sonst          -> 'Unbekannter Status'
   Sortiere nach AufnahmeDatum aufsteigend.
   Hinweis: Einfaches CASE mit Status.
*/

-- Eigene Lösung:



/* Aufgabe 2: Zimmerzuweisung erkennen
   Zeige PatientID, Vorname, Nachname und ZimmerID aller Patienten.
   Ergänze eine Spalte Zimmerzuweisung:
   - ZimmerID fehlt     -> 'Kein Zimmer zugewiesen'
   - ZimmerID vorhanden -> 'Zimmer zugewiesen'
   Sortiere nach Nachname und Vorname aufsteigend.
   Hinweis: Gesuchtes CASE und IS NULL.
*/

-- Eigene Lösung:



/* Aufgabe 3: Patienten nach Geburtsjahrgängen einteilen
   Zeige PatientID, Vorname, Nachname und Geburtsdatum.
   Ergänze eine Spalte Geburtsgruppe:
   - Geburtsjahr vor 1970     -> 'Vor 1970'
   - Geburtsjahr 1970 bis 1999 -> '1970 bis 1999'
   - Geburtsjahr ab 2000      -> 'Ab 2000'
   Sortiere nach Geburtsdatum aufsteigend.
   Hinweis: YEAR und aufsteigende Grenzen in den WHEN-Zweigen.
*/

-- Eigene Lösung:



/* Aufgabe 4: Termine nach Tageszeit einteilen
   Zeige TerminID, PatientID und TerminDatum.
   Ergänze eine Spalte Tageszeit:
   - Uhrzeit vor 12:00 Uhr                -> 'Vormittag'
   - Uhrzeit ab 12:00 Uhr bis vor 18:00 Uhr -> 'Nachmittag'
   - Uhrzeit ab 18:00 Uhr                 -> 'Abend'
   Sortiere nach TerminDatum aufsteigend.
   Hinweis: DATEPART mit HOUR und gesuchtes CASE.
*/

-- Eigene Lösung:



/* Aufgabe 5: Aufenthaltsdauer einteilen
   Zeige AufenthaltID, PatientID, AufnahmeDatum und EntlassungsDatum.
   Ergänze eine Spalte Aufenthaltsgruppe:
   - Kein Entlassungsdatum -> 'Noch offen'
   - Dauer unter 7 Tagen   -> 'Kurz'
   - Dauer 7 bis 14 Tage   -> 'Mittel'
   - Dauer über 14 Tage    -> 'Lang'
   Berechne die Dauer mit DATEDIFF in Tagen. Aufnahme und Entlassung
   am selben Tag ergeben 0 Tage. Prüfe das fehlende Datum zuerst.
   Sortiere nach AufenthaltID aufsteigend.
   Hinweis: IS NULL, DATEDIFF und mehrere WHEN-Zweige.
*/

-- Eigene Lösung:



/* Aufgabe 6: Eigene Reihenfolge für Terminstatus
   Zeige TerminID, PatientID, TerminDatum und Status aller Termine.
   Sortiere die Statusgruppen in dieser Reihenfolge:
   1. 'abgesagt'
   2. 'geplant'
   3. 'durchgeführt'
   4. sonstige Statuswerte
   Sortiere innerhalb jeder Gruppe nach TerminDatum aufsteigend
   und bei gleichem Datum zusätzlich nach TerminID aufsteigend.
   Hinweis: CASE direkt in ORDER BY mit Zahlen als Ergebniswerten.
*/

-- Eigene Lösung:
