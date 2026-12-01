USE KrankenhausDB;
GO

/* ============================================================
   Stringformatierung in MS SQL Server: Aufgaben

   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Verwende nur SELECT-Abfragen. JOINs sind nicht erforderlich.
   Die Beispiele stehen in dql_stringformatierung_beispiele.sql.
   TRIM und CONCAT_WS benötigen SQL Server 2017 oder neuer.
   ============================================================ */


/* Aufgabe 1: Anzeigenamen formatieren
   Zeige PatientID, Vorname und Nachname aller Patienten.
   Ergänze eine Spalte Anzeigename im Format 'NACHNAME, vorname'.
   Der Nachname soll in Großbuchstaben, der Vorname in Kleinbuchstaben
   erscheinen, zum Beispiel 'MÜLLER, hans'.
   Sortiere nach Nachname und Vorname aufsteigend.
   Hinweis: CONCAT, UPPER und LOWER.
*/

-- Eigene Lösung:



/* Aufgabe 2: Personalinformationen mit Trennzeichen
   Zeige PersonalID und Qualifikation aus Pflegepersonal.
   Ergänze eine Spalte Personalinfo im Format
   'Vorname Nachname - Qualifikation', zum Beispiel
   'Maria Meyer - Pflegefachfrau'.
   Fehlt die Qualifikation (NULL), soll nur 'Vorname Nachname'
   ohne abschließendes Trennzeichen erscheinen.
   Sortiere nach Nachname und Vorname aufsteigend.
   Hinweis: CONCAT für den Namen, CONCAT_WS für die Personalinfo.
*/

-- Eigene Lösung:



/* Aufgabe 3: Diagnosecodes zerlegen und filtern
   Zeige DiagnoseID, Bezeichnung und ICDCode aller Diagnosen,
   deren ICDCode mit 'I' beginnt.
   Ergänze die Spalten Anfangsbuchstabe, LetzteZweiZeichen und
   ZweitesZeichen mit den entsprechenden Teilen des ICDCodes.
   Für 'I10' sollen die zusätzlichen Werte 'I', '10' und '1' entstehen.
   Sortiere nach ICDCode aufsteigend.
   Hinweis: LEFT, RIGHT und SUBSTRING; Positionen beginnen bei 1.
*/

-- Eigene Lösung:



/* Aufgabe 4: Namenslängen vergleichen
   Zeige PatientID und Nachname aller Patienten mit einem Nachnamen
   von mindestens acht Zeichen Länge.
   Ergänze Zeichenanzahl mit LEN und Bytes mit DATALENGTH. 
   Sortiere nach Zeichenanzahl absteigend und Nachname aufsteigend.
   Erkläre, weshalb LEN durch die angehängten Leerzeichen nicht wächst. 
*/

-- Eigene Lösung:


 


/* Aufgabe 6: Stationsbezeichnungen kürzen
   Zeige StationID und Name aller Stationen.
   Ersetze in einer zusätzlichen Spalte Kurzbezeichnung den Text
   'Station ' durch 'ST-'. Das Leerzeichen gehört zum Suchtext.
   Aus 'Station IM-1' soll beispielsweise 'ST-IM-1' werden.
   Sortiere nach StationID aufsteigend.
   Hinweis: REPLACE.
*/

-- Eigene Lösung:



/* Aufgabe 7: PZN mit Trennzeichen anzeigen
   Zeige MedikamentID, Name und PZN aller Medikamente mit einer
   vorhandenen PZN von genau acht Zeichen Länge.
   Füge in einer Spalte PznMitLeerzeichen nach dem vierten Zeichen
   ein Leerzeichen ein, ohne Zeichen zu entfernen.
   Aus '01234567' soll '0123 4567' werden.
   Sortiere nach MedikamentID aufsteigend.
   Hinweis: STUFF mit Löschlänge 0, LEN und IS NOT NULL.
*/

-- Eigene Lösung:



/* Aufgabe 8: Stationsnummer aus dem Namen auslesen
   Zeige StationID und Name aller Stationen.
   Ermittle die Position des ersten Bindestrichs als PositionBindestrich.
   Gib den vollständigen Text hinter diesem Bindestrich als Stationsnummer
   aus. Aus 'Station IM-1' soll beispielsweise '1' werden.
   Falls kein Bindestrich vorhanden ist, soll Stationsnummer den gesamten
   Namen enthalten; CHARINDEX liefert dann 0.
   Sortiere nach StationID aufsteigend.
   Hinweis: CHARINDEX, SUBSTRING und LEN.
*/

-- Eigene Lösung:



/* Aufgabe 9: Arztkennungen mit führenden Nullen
   Zeige ArztID, Vorname und Nachname aller Ärzte aus Aerzte.
   Ergänze eine Spalte Arztkennung mit dem Präfix 'ARZT-' und einer
   zehnstelligen, mit führenden Nullen aufgefüllten ArztID.
   Aus ArztID 1 soll 'ARZT-0000000001' werden.
   Zehn Stellen reichen für alle positiven IDs des vorhandenen INT-Datentyps.
   Sortiere nach ArztID aufsteigend.
   
*/

-- Eigene Lösung:



/* Aufgabe 10: Termininformationen formatieren
   Zeige TerminID, PatientID und TerminDatum aller Termine.
   Ergänze eine Spalte Terminnummer mit mindestens sechs Ziffern,
   zum Beispiel '000001' für TerminID 1.
   Eine Spalte TerminText mit dem Beispiel '01.01.2024 um 14:30 Uhr'  
   Sortiere nach dem ursprünglichen TerminDatum und TerminID aufsteigend.
   
*/

-- Eigene Lösung:
