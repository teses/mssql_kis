/* ============================================================
   Lösung: Abfragen für Patientenrechnungen
   MS SQL Server / SQL Server Express

   Zuerst ddl_create_invoice_tables.sql und anschließend
   dml_insert_testdata.sql ausführen.
   ============================================================ */

USE KrankenhausDB;
GO

/* 1. Alle Rechnungen mit Patient und ausstellendem Arzt.
   ArztID aus dem Rechnungskopf verweist auf den Aussteller. */
SELECT
    r.Rechnungsnummer,
    CONCAT(p.Vorname, ' ', p.Nachname) AS Patient,
    CONCAT(a.Vorname, ' ', a.Nachname) AS AusstellenderArzt,
    r.Rechnungsdatum,
    r.Status
FROM dbo.Rechnungen AS r
INNER JOIN dbo.Patienten AS p ON p.PatientID = r.PatientID
INNER JOIN dbo.Aerzte AS a  ON a.ArztID = r.ArztID
ORDER BY r.Rechnungsdatum, r.Rechnungsnummer;
GO


-- zusätzlich noch mit der Summe der positionen
SELECT
    r.Rechnungsnummer,
    CONCAT(p.Vorname, ' ', p.Nachname) AS Patient,
    CONCAT(a.Vorname, ' ', a.Nachname) AS AusstellenderArzt,
    r.Rechnungsdatum,
    r.Status,
	(
		SELECT SUM(rp.Menge * rp.Einzelpreis) FROM Rechnungspositionen AS rp WHERE rp.RechnungID = r.RechnungID
	) AS Rechnungssumme,
	(
		SELECT COUNT(*) FROM Rechnungspositionen AS rp WHERE rp.RechnungID = r.RechnungID
	) AS Positionen
FROM dbo.Rechnungen AS r
INNER JOIN dbo.Patienten AS p ON p.PatientID = r.PatientID
INNER JOIN dbo.Aerzte AS a  ON a.ArztID = r.ArztID
ORDER BY r.Rechnungsdatum, r.Rechnungsnummer;
GO

 
/* 2. Positionen einer ausgewählten Rechnung.
   Die Rechnungsnummer kann für andere Rechnungen geändert werden.
   LEFT JOIN erhält Positionen ohne Behandlung. Datum und
   behandelnder Arzt bleiben bei diesen Positionen NULL. */
DECLARE @Rechnungsnummer VARCHAR(30) = 'RE-TEST-001';

SELECT
    r.Rechnungsnummer,
    rp.Positionsnummer,
    rp.Bezeichnung,
    b.Datum AS Behandlungsdatum,
    CASE
        WHEN b.BehandlungID IS NULL THEN NULL
        ELSE CONCAT(a.Vorname, ' ', a.Nachname)
    END AS BehandelnderArzt,
    rp.Menge,
    rp.Einzelpreis,
    rp.Menge * rp.Einzelpreis AS Positionsbetrag
FROM dbo.Rechnungen AS r
INNER JOIN dbo.Rechnungspositionen AS rp ON rp.RechnungID = r.RechnungID
LEFT JOIN dbo.Behandlungen AS b ON b.BehandlungID = rp.BehandlungID
LEFT JOIN dbo.Aerzte AS a ON a.ArztID = b.ArztID
WHERE r.Rechnungsnummer = @Rechnungsnummer
ORDER BY rp.Positionsnummer;
GO

/* 3. Gesamtbetrag jeder Rechnung, einschließlich stornierter.
   SUM addiert die Positionsbeträge je Rechnung.
   LEFT JOIN zeigt auch Rechnungen ohne Positionen;
   COALESCE ersetzt deren fehlende Summe durch 0. */
SELECT
    r.Rechnungsnummer,
    COALESCE(SUM(rp.Menge * rp.Einzelpreis), 0) AS Gesamtbetrag
FROM dbo.Rechnungen AS r
LEFT JOIN dbo.Rechnungspositionen AS rp
    ON rp.RechnungID = r.RechnungID
GROUP BY r.RechnungID, r.Rechnungsnummer
ORDER BY r.Rechnungsnummer;
GO

/* 4. Offene Rechnungen, deren Fälligkeitsdatum vor heute liegt.
   CAST entfernt die Uhrzeit: Eine heute fällige Rechnung ist
   noch nicht überfällig. Bezahlte und stornierte sind ausgeschlossen. */
SELECT
    r.Rechnungsnummer,
    CONCAT(p.Vorname, ' ', p.Nachname) AS Patient,
    r.FaelligAm,
    COALESCE(SUM(rp.Menge * rp.Einzelpreis), 0) AS Gesamtbetrag
FROM dbo.Rechnungen AS r
INNER JOIN dbo.Patienten AS p
    ON p.PatientID = r.PatientID
LEFT JOIN dbo.Rechnungspositionen AS rp
    ON rp.RechnungID = r.RechnungID
WHERE r.Status = 'offen'
    AND r.FaelligAm < CAST(GETDATE() AS DATE)
GROUP BY
    r.RechnungID, r.Rechnungsnummer,
    p.Vorname, p.Nachname, r.FaelligAm
ORDER BY r.FaelligAm, r.Rechnungsnummer;
GO

/* 5. Positionen mit unterschiedlichen Ärzten für Behandlung
   und Rechnungsausstellung. Aerzte wird mit zwei Aliasnamen
   eingebunden, um beide Rollen getrennt anzuzeigen.
   Verglichen werden IDs, da Namen nicht eindeutig sein müssen.
   INNER JOIN schließt Positionen ohne Behandlung hier bewusst aus. */
SELECT
    r.Rechnungsnummer,
    rp.Positionsnummer,
    rp.Bezeichnung,
    CONCAT(p.Vorname, ' ', p.Nachname) AS Patient,
    b.Datum AS Behandlungsdatum,
    CONCAT(behandler.Vorname, ' ', behandler.Nachname) AS BehandelnderArzt,
    CONCAT(aussteller.Vorname, ' ', aussteller.Nachname) AS AusstellenderArzt
FROM dbo.Rechnungen AS r
INNER JOIN dbo.Rechnungspositionen AS rp ON rp.RechnungID = r.RechnungID
INNER JOIN dbo.Patienten AS p  ON p.PatientID = r.PatientID
INNER JOIN dbo.Behandlungen AS b  ON b.BehandlungID = rp.BehandlungID
INNER JOIN dbo.Aerzte AS behandler   ON behandler.ArztID = b.ArztID
INNER JOIN dbo.Aerzte AS aussteller  ON aussteller.ArztID = r.ArztID
WHERE b.ArztID <> r.ArztID
ORDER BY r.Rechnungsnummer, rp.Positionsnummer;
GO
