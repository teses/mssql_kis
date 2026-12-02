USE KrankenhausDB;
GO

/* ============================================================
   Aggregationsfunktionen in MS SQL Server: Aufgaben

   Schreibe deine Abfrage jeweils unter die passende Aufgabe.
   Verwende nur SELECT-Abfragen. JOINs sind nicht erforderlich.
   Die Beispiele stehen in dql_aggregationen_beispiele.sql.
   Aufgaben mit einer Mindestanzahl können je nach Testdaten
   ein leeres Ergebnis liefern.
   ============================================================ */


/* Aufgabe 1: Aktive Aufenthalte zählen
   Ermittle die Anzahl der Aufenthalte mit Status 'aktiv'.
   Nenne die Ergebnisspalte AnzahlAktiveAufenthalte.
   Hinweis: COUNT(*) und WHERE.
*/

-- Eigene Lösung:



/* Aufgabe 2: Termine und unterschiedliche Patienten zählen
   Ermittle in einer Abfrage:
   - die Gesamtzahl der Termine als AnzahlTermine,
   - die Anzahl unterschiedlicher Patienten mit mindestens einem
     Termin als AnzahlPatientenMitTermin.
   Ein Patient mit mehreren Terminen soll bei der zweiten Anzahl
   nur einmal gezählt werden. Berücksichtige alle Terminstatuswerte.
   Hinweis: Tabelle Termine, COUNT(*) und COUNT(DISTINCT ...).
*/

-- Eigene Lösung:



/* Aufgabe 3: Fehlende Qualifikationsangaben erkennen
   Ermittle in einer Abfrage für die Tabelle Pflegepersonal:
   - die Gesamtzahl der Pflegekräfte als AnzahlPflegekraefte,
   - die Anzahl mit einer Qualifikation ungleich NULL als MitQualifikation,
   - die Anzahl mit Qualifikation IS NULL als OhneQualifikation.
   Eine leere Zeichenfolge gilt bei dieser Aufgabe als vorhandener Wert.
   Hinweis: COUNT(*) und COUNT(Qualifikation); bilde für die fehlenden
   Angaben die Differenz der beiden Zählergebnisse.
*/

-- Eigene Lösung:



/* Aufgabe 4: Zeitraum der gespeicherten Behandlungen
   Ermittle den frühesten und den spätesten Wert der Spalte Datum
   aus der Tabelle Behandlungen.
   Nenne die Ergebnisspalten ErsteBehandlung und LetzteBehandlung.
   Gib nur die beiden Zeitpunkte aus, keine einzelnen Behandlungszeilen.
   Hinweis: MIN und MAX.
*/

-- Eigene Lösung:



/* Aufgabe 5: Dauer abgeschlossener Aufenthalte auswerten
   Berücksichtige nur Aufenthalte mit Status 'abgeschlossen'
   und einem vorhandenen Entlassungsdatum.
   Berechne die Aufenthaltsdauer mit DATEDIFF in Tagen.
   Aufnahme und Entlassung am selben Tag ergeben 0 Tage.
   Ermittle in einer Abfrage:
   - die Summe der Aufenthaltstage als SummeAufenthaltstage,
   - die durchschnittliche Dauer als DurchschnittlicheAufenthaltstage,
   - die kürzeste Dauer als KuerzesterAufenthalt,
   - die längste Dauer als LaengsterAufenthalt.
   Der Durchschnitt soll Nachkommastellen berücksichtigen.
   Hinweis: SUM, AVG, MIN, MAX und CAST vor AVG.
*/

-- Eigene Lösung:



/* Aufgabe 6: Patientenzahl je Versicherung
   Ermittle für jede in Patienten vorkommende VersicherungID
   die Anzahl der zugeordneten Patienten.
   Zeige VersicherungID und AnzahlPatienten.
   Sortiere nach AnzahlPatienten absteigend und bei gleicher Anzahl
   nach VersicherungID aufsteigend.
   Die Ausgabe der Versicherungsnamen ist nicht erforderlich.
   Hinweis: Tabelle Patienten, GROUP BY und COUNT(*).
*/

-- Eigene Lösung:



/* Aufgabe 7: Ärzte mit mindestens fünf geplanten Terminen
   Berücksichtige nur Termine mit Status 'geplant'.
   Ermittle die Anzahl dieser Termine je ArztID.
   Zeige nur Ärzte mit mindestens fünf geplanten Terminen.
   Gib ArztID und AnzahlGeplanteTermine aus.
   Sortiere nach AnzahlGeplanteTermine absteigend und bei gleicher
   Anzahl nach ArztID aufsteigend.
   Hinweis: Tabelle Termine; WHERE filtert die Zeilen vor dem
   Gruppieren, HAVING filtert anschließend die Gruppen.
*/

-- Eigene Lösung:
