USE KrankenhausDB;
GO

/* ============================================================
   Subselects in MS SQL Server: Beispiele

   Zehn Beispiele zum gemeinsamen Ausprobieren.
   Teilnehmeraufgaben stehen in dql_subselects_aufgaben.sql.
   Alle Abfragen lesen nur Daten und benötigen keine JOINs.

   Ein Subselect ist eine SELECT-Abfrage innerhalb einer anderen Abfrage.

   Arten von Subselects:
   1. Single Row Subselect: Liefert einen einzelnen Vergleichswert.
      Operatoren: =, >, <, >=, <=, !=
      Beispiele 1 und 2: Vergleich mit MIN und AVG.

   2. Multiple Row Subselect: Liefert eine Menge von Vergleichswerten.
      Operatoren: IN, ANY, ALL
      Beispiele 3 bis 6: IN, ANY, ALL und ergänzend NOT IN.

   3. Correlated Subselect: Die Unterabfrage bezieht sich auf die äußere Abfrage.
      Beispiele 7 bis 9: EXISTS, NOT EXISTS und eine Anzahl je Patient.

    4. Subselect Positionen - Subselects können an mehreren Stellen stehen:

    SELECT 
        *,
        (SELECT ....) 
    FROM 
        (SELECT ....) AS derivate
    WHERE 
        spalte = (SELECT ....)
    HAVING
        spalte = (SELECT ....)

   Die dritte Art beschreibt die Abhängigkeit von der äußeren Abfrage.
   Ein korrelierter Subselect kann selbst einen einzelnen Wert liefern,
   wie COUNT(*) in Beispiel 9.

   Ergänzung in Beispiel 10: Ein Subselect als Tabelle in FROM.
   ============================================================ */


/* ============================================================
   1. Single Row Subselect - ein einzelner Vergleichswert

   Die folgenden skalaren Subselects liefern eine Zeile mit einer Spalte.
   Die Aggregation MIN beziehungsweise AVG bildet den Vergleichswert.
   Ohne passende Daten liefern diese Aggregationen NULL.
   Ein skalarer Subselect mit mehreren Ergebniszeilen würde einen Fehler auslösen.
   ============================================================ */


-- Beispiel 1: Skalarer Subselect in WHERE - die ältesten Patienten.
-- MIN liefert das früheste Geburtsdatum als einzelnen Vergleichswert.
-- Haben mehrere Patienten dieses Geburtsdatum, erscheinen alle in der Ausgabe.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    p.Geburtsdatum
FROM dbo.Patienten AS p
WHERE p.Geburtsdatum = (
    SELECT MIN(Geburtsdatum)
    FROM dbo.Patienten
)
ORDER BY p.PatientID ASC;


-- Beispiel 1a
-- ------------------------------------------------------------
SELECT 
MIN(YEAR(Geburtsdatum)), 
AVG(YEAR(Geburtsdatum)),
MAX(YEAR(Geburtsdatum)) FROM Patienten

SELECT AVG(YEAR(Geburtsdatum)) FROM Patienten;


SELECT * FROM Patienten
WHERE 
  YEAR(Geburtsdatum) >= (SELECT AVG(YEAR(Geburtsdatum)) FROM Patienten)
ORDER BY Geburtsdatum ASC;



-- Beispiel 2: Abgeschlossene Aufenthalte mit überdurchschnittlicher Dauer.
-- Die äußere Abfrage vergleicht jede Dauer mit dem gemeinsamen Durchschnitt.
-- Außen und innen gelten dieselben Filter für abgeschlossene Aufenthalte.
-- CAST vor AVG berücksichtigt Nachkommastellen beim Durchschnitt.
-- DATEDIFF liefert 0 Tage bei Aufnahme und Entlassung am selben Tag.
SELECT
    a.AufenthaltID,
    a.PatientID,
    DATEDIFF(DAY, a.AufnahmeDatum, a.EntlassungsDatum) AS Aufenthaltstage
FROM dbo.Aufenthalte AS a
WHERE a.Status = N'abgeschlossen'
  AND a.EntlassungsDatum IS NOT NULL
  AND DATEDIFF(DAY, a.AufnahmeDatum, a.EntlassungsDatum) > (
      SELECT AVG(CAST(
          DATEDIFF(DAY, AufnahmeDatum, EntlassungsDatum)
          AS DECIMAL(10, 2)
      ))
      FROM dbo.Aufenthalte
      WHERE Status = N'abgeschlossen'
        AND EntlassungsDatum IS NOT NULL
  )
ORDER BY Aufenthaltstage DESC, a.AufenthaltID ASC;


/* ============================================================
   2. Multiple Row Subselect - eine Menge von Vergleichswerten

   Der Subselect liefert eine Spalte mit mehreren möglichen Werten.
   Die Menge kann je nach Daten auch leer sein oder nur einen Wert enthalten.
   IN: Der äußere Wert muss in der Vergleichsmenge enthalten sein.
   ANY: Der Vergleich muss für mindestens einen Wert zutreffen.
   ALL: Der Vergleich muss für alle Werte zutreffen.
   ============================================================ */


-- Beispiel 3: IN - Patienten mit mindestens einem geplanten Termin.
-- Der Subselect liefert mehrere PatientIDs als Vergleichsmenge.
-- IN prüft die Zugehörigkeit; mehrere Termine vervielfachen die Patientenzeile nicht.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname
FROM dbo.Patienten AS p
WHERE p.PatientID IN (
    SELECT t.PatientID
    FROM dbo.Termine AS t
    WHERE t.Status = N'geplant'
)
ORDER BY p.PatientID ASC;


-- Beispiel 4: ANY - vor mindestens einem Patienten der Versicherung 1 geboren.
-- Ein früheres Geburtsdatum bedeutet hier: Der Patient ist älter.
-- < ANY genügt, wenn das äußere Datum kleiner als mindestens ein Vergleichsdatum ist.
-- Die VersicherungID 1 legt die Vergleichsgruppe für Beispiele 4 und 5 fest.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    p.Geburtsdatum
FROM dbo.Patienten AS p
WHERE p.Geburtsdatum < ANY (
    SELECT vergleich.Geburtsdatum
    FROM dbo.Patienten AS vergleich
    WHERE vergleich.VersicherungID = 1
)
ORDER BY p.Geburtsdatum ASC, p.PatientID ASC;


-- Beispiel 5: ALL - vor allen Patienten der Versicherung 1 geboren.
-- Dieselbe Vergleichsgruppe wie in Beispiel 4, aber nun muss jeder Vergleich zutreffen.
-- < ALL verlangt ein früheres Datum als jedes Geburtsdatum der Vergleichsgruppe.
-- Geburtsdatum ist NOT NULL; die Vergleichsmenge enthält deshalb keine NULL-Werte.
-- Ist die Vergleichsgruppe leer, ist < ANY falsch und < ALL wahr.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    p.Geburtsdatum
FROM dbo.Patienten AS p
WHERE p.Geburtsdatum < ALL (
    SELECT vergleich.Geburtsdatum
    FROM dbo.Patienten AS vergleich
    WHERE vergleich.VersicherungID = 1
)
ORDER BY p.Geburtsdatum ASC, p.PatientID ASC;


-- Beispiel 6: NOT IN - Zimmer ohne zugeordnete Patienten.
-- Patienten.ZimmerID kann NULL sein; diese Werte vorher ausschließen.
-- Enthält die Vergleichsmenge NULL, ergibt NOT IN für nicht enthaltene
-- ZimmerIDs UNKNOWN statt TRUE. WHERE würde diese Zeilen dann nicht ausgeben.
SELECT
    z.ZimmerID,
    z.ZimmerNr,
    z.Zimmertyp
FROM dbo.Zimmer AS z
WHERE z.ZimmerID NOT IN (
    SELECT p.ZimmerID
    FROM dbo.Patienten AS p
    WHERE p.ZimmerID IS NOT NULL
)
ORDER BY z.ZimmerID ASC;


/* ============================================================
   3. Correlated Subselect - Bezug auf die äußere Abfrage

   Die Unterabfrage verwendet einen Alias aus der äußeren Abfrage.
   So wird jeweils nach Daten zum aktuellen Patienten oder Arzt gefragt.
   Auf den Bezug zwischen innerem und äußerem Alias achten.
   ============================================================ */


-- Beispiel 7: EXISTS - Patienten mit mindestens einer Behandlung.
-- b.PatientID = p.PatientID verknüpft den Subselect mit der äußeren Zeile.
-- EXISTS prüft nur, ob passende Zeilen existieren; SELECT 1 ist dafür üblich.
-- Auch bei mehreren Behandlungen erscheint jeder Patient nur einmal.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname
FROM dbo.Patienten AS p
WHERE EXISTS (
    SELECT 1
    FROM dbo.Behandlungen AS b
    WHERE b.PatientID = p.PatientID
)
ORDER BY p.PatientID ASC;


-- Beispiel 8: NOT EXISTS - Ärzte ohne gespeicherte Behandlung.
-- Für den jeweiligen Arzt darf keine passende Behandlung existieren.
-- NOT EXISTS benötigt im Unterschied zu NOT IN keine NULL-freie Vergleichsmenge.
SELECT
    a.ArztID,
    a.Vorname,
    a.Nachname
FROM dbo.Aerzte AS a
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Behandlungen AS b
    WHERE b.ArztID = a.ArztID
)
ORDER BY a.ArztID ASC;


-- Beispiel 9: Korrelierter Subselect in SELECT - Terminzahlen je Patient.
-- Der Subselect bezieht sich über p.PatientID auf den jeweiligen Patienten.
-- COUNT(*) liefert genau einen Wert und ergibt ohne passende Termine 0.
-- Alle Patienten bleiben in der Ausgabe erhalten.
SELECT
    p.PatientID,
    p.Vorname,
    p.Nachname,
    (
        SELECT COUNT(*)
        FROM dbo.Termine AS t
        WHERE t.PatientID = p.PatientID
    ) AS AnzahlTermine
FROM dbo.Patienten AS p
ORDER BY AnzahlTermine DESC, p.PatientID ASC;


/* ============================================================
   Ergänzung: Ein Subselect als Tabelle in FROM

   Hier wird das Ergebnis als Tabelle mit mehreren Spalten weiterverwendet.
   Das ist ein weiterer Einsatzort einer Unterabfrage, keine vierte Art.
   ============================================================ */


-- Beispiel 10: Subselect in FROM - Ärzte mit mindestens fünf Behandlungen.
-- Die innere Abfrage bildet eine Ergebnistabelle mit einer Zeile je ArztID.
-- Diese abgeleitete Tabelle benötigt einen Alias, hier behandlungszahlen.
-- Die äußere Abfrage kann ihre Ergebnisspalte AnzahlBehandlungen mit WHERE filtern.
SELECT
    behandlungszahlen.ArztID,
    behandlungszahlen.AnzahlBehandlungen
FROM (
    SELECT
        b.ArztID,
        COUNT(*) AS AnzahlBehandlungen
    FROM dbo.Behandlungen AS b
    GROUP BY b.ArztID
) AS behandlungszahlen
WHERE behandlungszahlen.AnzahlBehandlungen >= 5
ORDER BY behandlungszahlen.AnzahlBehandlungen DESC, behandlungszahlen.ArztID ASC;


/* Merke:
   Single Row: Vergleich mit einem einzelnen Wert, zum Beispiel mit = oder >.
   Multiple Row: Vergleich mit einer Wertemenge über IN, ANY oder ALL.
   Correlated: Die Unterabfrage bezieht sich auf die äußere Abfrage.
   ANY bedeutet mindestens ein passender Vergleich, ALL bedeutet alle Vergleiche.
   EXISTS prüft auf vorhandene Zeilen, NOT EXISTS auf fehlende Zeilen.
   Bei korrelierten Unterabfragen die äußeren und inneren Aliase beachten.
   NOT IN erfordert besondere Aufmerksamkeit, wenn der Subselect NULL liefern kann.
   Beispiele mit Mindestanzahlen können je nach Testdaten leer bleiben.
*/
