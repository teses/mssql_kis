

USE KrankenhausDB;

-- Aufsteigend sortieren
SELECT * FROM Versicherungen ORDER BY Name ASC;

-- Absteigend sortieren
SELECT * FROM Versicherungen ORDER BY Name DESC;

-- Sortierung nach mehreren Spalten
SELECT Vorname, Nachname 
FROM Patienten ORDER BY Vorname ASC, Nachname ASC

-- Problem: wenn gleiche Vornamen vorkommen ist die Reihenfolge der Nachnahmen nicht bestimmt
SELECT PatientID, Vorname, Nachname 
FROM Patienten ORDER BY Vorname ASC, PatientID ASC

-- man kann soviele Spalten nehmen wie man will (kombinieren)
SELECT Vorname, Nachname 
FROM Patienten ORDER BY Vorname DESC, Nachname ASC, PatientID ASC


-- -----------------------------------------------------------------------
-- NULL sortierung
SELECT * FROM Patienten ORDER BY ZimmerID ASC

-- nach ZimmerID sortieren aufsteigend (aber die NULL am Ende)
SELECT 
	*,
	(CASE WHEN ZimmerID IS NULL THEN 1 ELSE 0 END) AS ZimmerIDInt
FROM Patienten 
ORDER BY 
	(CASE WHEN ZimmerID IS NULL THEN 1 ELSE 0 END) ASC,
	ZimmerID DESC

-- Falls es die SQL Version erlaubt kann man aliase benutzen
SELECT 
	*,
	(CASE WHEN ZimmerID IS NULL THEN 1 ELSE 0 END) AS ZimmerIDInt
FROM Patienten 
ORDER BY 
	ZimmerIDInt ASC,
	ZimmerID DESC

-- 
SELECT *
FROM Patienten 
ORDER BY 
	(CASE WHEN ZimmerID IS NULL THEN 1 ELSE 0 END) ASC,
	ZimmerID DESC


-- Beispiel
SELECT *
FROM dbo.Termine
ORDER BY
    CASE Status
        WHEN 'geplant' THEN 1
        WHEN 'durchgeführt' THEN 2
        WHEN 'abgesagt' THEN 3
        ELSE 4
    END ASC,
    TerminDatum ASC,
    TerminID ASC;	 