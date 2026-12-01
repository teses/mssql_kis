
-- ------------------------------------------------------------------
-- Vergleichsoperatoren
-- >, >=, < , <=, <> , != , =
SELECT * FROM Zimmer WHERE Etage >= 1 

-- Between für Bereiche. Grenzen sind eingeschlossen
SELECT * FROM Zimmer WHERE Etage BETWEEN 3 AND 5

SELECT * FROM Zimmer WHERE Etage >= 3 AND Etage <= 5

-- Wenn man die logik umdreht, muss man auch den Operator tauschen
SELECT * FROM Zimmer WHERE Etage < 3 OR Etage > 5

-- Alle Termine die NICHT abgesagt sind
SELECT * FROM Termine WHERE Status > 'abgesagt'
SELECT * FROM Termine WHERE Status != 'abgesagt'

-- Datumsvergleich
SELECT * FROM Termine WHERE TerminDatum > '2026-11-21 23:59:59'
ORDER BY TerminDatum ASC

SELECT 
* ,
CAST(TerminDatum AS DATE) AS test,
CAST(TerminDatum AS TIME(0)) AS test1
FROM Termine WHERE CAST(TerminDatum AS DATE) > '20261121'


-- ------------------------------------------------------------------
-- Logische Operatoren: AND , OR , NICHT
-- Gibt es ein XOR ?  => NEIN nicht direkt
-- XOR => (A AND !B) OR (!A AND B)

SELECT * FROM Zimmer WHERE Zimmertyp = 'Einzelzimmer' OR Zimmertyp = 'Zweibettzimmer'
 
-- ------------------------------------------------------------------
-- LIKE - Suche und finden
-- Wildcard für mehrere Zeichen
SELECT * FROM Patienten WHERE Nachname LIKE 'M%' 

SELECT * FROM Patienten WHERE Nachname LIKE 'M%er' 

-- _ steht für genau EIN Zeichen
SELECT * FROM Patienten WHERE Nachname LIKE 'M__ler' 

-- REGEXP_LIKE
SELECT * FROM Patienten WHERE REGEXP_LIKE(Nachname, '^[EH]')

Select * From Zimmer where REGEXP_LIKE(Zimmertyp,'Einzelzimmer|Zweibettzimmer')

-- ------------------------------------------------------------------
-- Filter anhand einer Liste
SELECT * FROM Zimmer WHERE Zimmertyp = 'Einzelzimmer' OR Zimmertyp = 'Zweibettzimmer'
 
SELECT * FROM Zimmer WHERE Zimmertyp IN ('Einzelzimmer','Zweibettzimmer')
SELECT * FROM Zimmer WHERE Zimmertyp NOT IN ('Einzelzimmer','Zweibettzimmer')

SELECT * FROM Zimmer WHERE Zimmertyp IN ( SELECT * FROM anderetabelle WHERE a=b)

-- ------------------------------------------------------------------
-- Besonderheit NULL   
-- Abfragen mit dem Wort IS  
SELECT * FROM Patienten WHERE ZimmerID IS NULL
SELECT * FROM Patienten WHERE ZimmerID IS NOT NULL
 