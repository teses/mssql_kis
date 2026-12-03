


DECLARE @Heute DATE = CAST(GETDATE() AS DATE);

SET IDENTITY_INSERT Rechnungen ON

INSERT INTO dbo.Rechnungen
    (RechnungID,Rechnungsnummer, PatientID, ArztID, Rechnungsdatum, FaelligAm, Status)
VALUES
    (1,'RE-TEST-001', 1, 2, DATEADD(DAY, -45, @Heute), DATEADD(DAY, -31, @Heute), 'offen'),
    (2,'RE-TEST-002', 2, 2, DATEADD(DAY, -30, @Heute), DATEADD(DAY, -16, @Heute), 'bezahlt'),
    (3,'RE-TEST-003', 3, 3, DATEADD(DAY, -10, @Heute), DATEADD(DAY,   4, @Heute), 'offen'),
    (4,'RE-TEST-004', 4, 1, DATEADD(DAY, -20, @Heute), DATEADD(DAY,  -6, @Heute), 'storniert'),
    (5,'RE-TEST-005', 1, 1, DATEADD(DAY,  -7, @Heute), DATEADD(DAY,   7, @Heute), 'bezahlt'),
    (6,'RE-TEST-006', 2, 2, @Heute,                    DATEADD(DAY,  14, @Heute), 'offen');


INSERT INTO dbo.Rechnungspositionen
    (RechnungID, BehandlungID, Positionsnummer, Bezeichnung, Menge, Einzelpreis)
VALUES
    (1, 1, 1,    N'Allgemeine Untersuchung',          1, 60.00),
    (1, NULL, 2, N'Zimmerzuschlag pro Tag',           3, 40.00),
    (2, 2, 1,    N'Blutuntersuchung',                 1, 35.00),
    (2, 2, 2,    N'Verbrauchsmaterial zur Behandlung', 1,  5.00),
    (3, 3, 1,    N'Kontrolluntersuchung',              1, 45.00),
    (3, NULL, 2, N'Zimmerzuschlag pro Tag',           2, 40.00),
    (4, 4, 1,    N'Medikamentöse Behandlung',         1, 50.00),
    (4, 4, 2,    N'Verbrauchsmaterial zur Behandlung', 2,  7.50),
    (5, NULL, 1, N'Zimmerzuschlag pro Tag',           2, 40.00),
    (5, NULL, 2, N'Wahlleistung Verpflegung pro Tag', 2, 12.50),
    (6, NULL, 1, N'Zimmerzuschlag pro Tag',           1, 40.00),
    (6, NULL, 2, N'Wahlleistung Verpflegung pro Tag', 1, 12.50)


    