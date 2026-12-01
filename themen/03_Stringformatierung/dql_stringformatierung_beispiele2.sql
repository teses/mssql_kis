

-- concatenation - Verkettung
SELECT 
	*,
	Vorname + Nachname AS AnzeigeName,
	VersicherungID + ZimmerID AS Test
FROM Patienten 


-- 
SELECT 
	*,
	Vorname + ' ' + Nachname AS AnzeigeName,
	Nachname + ', ' + Vorname AS AnzeigeName2, 
	CONCAT(Vorname, ' ', Nachname) AS AnzeigeName3
FROM Patienten 


SELECT 
	*,
	CONCAT_WS(' | ', Vorname, Nachname, Qualifikation) AS NameQuali,
	CONCAT_WS(';', Vorname, Nachname, Qualifikation) AS CSVSemikolon 
FROM Pflegepersonal 

SELECT CONCAT_WS(';', PersonalID, Vorname, Nachname, Qualifikation) AS CSVSemikolon 
FROM Pflegepersonal 


-- 
SELECT 
	*,
	UPPER(Vorname) AS VornameUpper,
	LOWER(Nachname) AS NachnameUpper,
	LEFT(Vorname, 2) AS VornameLeft,
	RIGHT(Vorname, 2) AS VornameRight,
	SUBSTRING(Vorname, 2, 4) AS Sub,
	LEN(Vorname) AS VornameLength,
	LEN(Nachname) AS NachnameLength,
	DATALENGTH(Nachname) AS  NachnameDataLength
FROM Patienten 

-- Ersetzen und einfügen
SELECT 
	*,
	REPLACE(Name, 'Station', 'Bereich')  AS NameNeu,
	STUFF(Name, 9, 0, '- ') AS NameStuff
FROM Stationen 

SELECT 
	*,
	CHARINDEX(' ', Name) AS PosLeerzeichen,
	REPLACE(Name, 'Station ', '')  AS NameNeu,
	TRIM(
		SUBSTRING( 
			Name, 
			CHARINDEX(' ', Name) , 
			LEN(Name)
			)
		) AS Sub  
FROM Stationen


SELECT 
	RIGHT(REPLICATE('0', 4) + CAST(AbteilungID as VARCHAR(4)), 4) 
FROM Stationen

