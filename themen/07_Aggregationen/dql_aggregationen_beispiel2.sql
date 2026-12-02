

-- 
-- Wieviel Patienten, wie oft behandelt wurden.
SELECT 
	Menge AS BehandlungsMenge ,
	COUNT(*) AS AnzahlDerPatienten
FROM 
(
	SELECT 
		COUNT(PatientID) AS Menge
	FROM Behandlungen
	GROUP BY PatientID
) AS TableA
GROUP BY Menge