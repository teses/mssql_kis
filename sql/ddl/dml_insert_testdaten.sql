USE KrankenhausDB;
GO

/* ============================================================
   TESTDATEN FÜR KrankenhausDB
   SQL Server / SQL Server Express

   Erzeugt:
   - 5 Versicherungen
   - 6 Abteilungen
   - 15 Ärzte
   - 30 Pflegekräfte
   - 12 Stationen
   - 60 Zimmer
   - 100 Patienten
   - 120 Aufenthalte
   - 90 Stationseinsätze
   - 150 Termine
   - 160 Behandlungen
   - 30 Medikamente
   - 120 Medikamentenverordnungen
   - 20 Diagnosen
   - 160 Behandlungsdiagnosen
   ============================================================ */


/* ============================================================
   3. VERSICHERUNGEN
   ============================================================ */

INSERT INTO Versicherungen (Name)
VALUES
    ('AOK Rheinland/Hamburg'),
    ('Techniker Krankenkasse'),
    ('Barmer'),
    ('DAK-Gesundheit'),
    ('IKK classic');

GO


/* ============================================================
   4. ABTEILUNGEN / FACHBEREICHE
   ============================================================ */

INSERT INTO Abteilungen (Name)
VALUES
    ('Innere Medizin'),
    ('Chirurgie'),
    ('Kardiologie'),
    ('Neurologie'),
    ('Orthopädie'),
    ('Radiologie');

GO


/* ============================================================
   5. ÄRZTE
   ============================================================ */

INSERT INTO Aerzte
    (AbteilungID, Vorname, Nachname)
VALUES
    (1, 'Alexander', 'Brenner'),
    (1, 'Katharina', 'Busch'),
    (1, 'Johannes', 'Döring'),

    (2, 'Wolfgang', 'Eckert'),
    (2, 'Franziska', 'Friedrich'),
    (2, 'Sebastian', 'Geisler'),

    (3, 'Matthias', 'Henning'),
    (3, 'Christine', 'Jung'),
    (3, 'Florian', 'Kaufmann'),

    (4, 'Stephan', 'Lindner'),
    (4, 'Miriam', 'Möller'),
    (4, 'Tobias', 'Peters'),

    (5, 'Roland', 'Riedel'),
    (5, 'Nadine', 'Scholz'),
    (5, 'Benjamin', 'Vogt');
GO


/* ============================================================
   6. PFLEGEPERSONAL
   ============================================================ */

INSERT INTO Pflegepersonal
    (AbteilungID, Vorname, Nachname, Qualifikation)
VALUES
    (1, 'Maria', 'Meyer', 'Pflegefachfrau'),
    (1, 'Claudia', 'Winkler', 'Pflegefachfrau'),
    (1, 'Stefan', 'Krause', 'Pflegefachmann'),
    (1, 'Petra', 'Schubert', 'Pflegefachfrau'),
    (1, 'Karin', 'Vogel', 'Pflegefachfrau'),

    (2, 'Sandra', 'Keller', 'Pflegefachfrau'),
    (2, 'Andreas', 'Günther', 'Pflegefachmann'),
    (2, 'Nicole', 'Frank', 'Pflegefachfrau'),
    (2, 'Thomas', 'Berger', 'Pflegefachmann'),
    (2, 'Monika', 'Roth', 'Pflegefachfrau'),

    (3, 'Sabine', 'Beck', 'Pflegefachfrau'),
    (3, 'Michael', 'Lorenz', 'Pflegefachmann'),
    (3, 'Ute', 'Baumann', 'Pflegefachfrau'),
    (3, 'Jürgen', 'Franke', 'Pflegefachmann'),
    (3, 'Anja', 'Albrecht', 'Pflegefachfrau'),

    (4, 'Elke', 'Winter', 'Pflegefachfrau'),
    (4, 'Ralf', 'Kraus', 'Pflegefachmann'),
    (4, 'Birgit', 'Jäger', 'Pflegefachfrau'),
    (4, 'Frank', 'Otto', 'Pflegefachmann'),
    (4, 'Heike', 'Simon', 'Pflegefachfrau'),

    (5, 'Petra', 'Seidel', 'Pflegefachfrau'),
    (5, 'Holger', 'Busch', 'Pflegefachmann'),
    (5, 'Gabi', 'Horn', 'Pflegefachfrau'),
    (5, 'Klaus', 'Berg', 'Pflegefachmann'),
    (5, 'Diana', 'Thomas', 'Pflegefachfrau'),

    (6, 'Nina', 'Hahn', 'Pflegefachfrau'),
    (6, 'Mark', 'Kuhn', 'Pflegefachmann'),
    (6, 'Susanne', 'Koch', 'Pflegefachfrau'),
    (6, 'Bernd', 'Reuter', 'Pflegefachmann'),
    (6, 'Lisa', 'Busch', 'Pflegefachfrau');

GO


/* ============================================================
   7. STATIONEN
   ============================================================ */

INSERT INTO Stationen
    (AbteilungID, Name, Beschreibung)
VALUES
    (1, 'Station IM-1', 'Allgemeine Innere Medizin'),
    (1, 'Station IM-2', 'Innere Medizin Schwerpunkt Gastroenterologie'),

    (2, 'Station CH-1', 'Allgemeine Chirurgie'),
    (2, 'Station CH-2', 'Viszeralchirurgie'),

    (3, 'Station KA-1', 'Kardiologie'),
    (3, 'Station KA-2', 'Herzüberwachung'),

    (4, 'Station NE-1', 'Allgemeine Neurologie'),
    (4, 'Station NE-2', 'Neurologische Überwachung'),

    (5, 'Station OR-1', 'Orthopädie'),
    (5, 'Station OR-2', 'Unfallchirurgie'),

    (6, 'Station RA-1', 'Radiologie'),
    (6, 'Station RA-2', 'Radiologische Diagnostik');

GO


/* ============================================================
   8. ZIMMER
   Jede Station bekommt 5 Zimmer.
   ============================================================ */

INSERT INTO Zimmer
    (StationID, ZimmerNr, Etage, Zimmertyp)
VALUES
    (1, '101', 1, 'Einzelzimmer'),
    (1, '102', 1, 'Zweibettzimmer'),
    (1, '103', 1, 'Zweibettzimmer'),
    (1, '104', 1, 'Dreibettzimmer'),
    (1, '105', 1, 'Einzelzimmer'),

    (2, '201', 2, 'Einzelzimmer'),
    (2, '202', 2, 'Zweibettzimmer'),
    (2, '203', 2, 'Zweibettzimmer'),
    (2, '204', 2, 'Dreibettzimmer'),
    (2, '205', 2, 'Einzelzimmer'),

    (3, '301', 3, 'Einzelzimmer'),
    (3, '302', 3, 'Zweibettzimmer'),
    (3, '303', 3, 'Zweibettzimmer'),
    (3, '304', 3, 'Dreibettzimmer'),
    (3, '305', 3, 'Einzelzimmer'),

    (4, '401', 4, 'Einzelzimmer'),
    (4, '402', 4, 'Zweibettzimmer'),
    (4, '403', 4, 'Zweibettzimmer'),
    (4, '404', 4, 'Dreibettzimmer'),
    (4, '405', 4, 'Einzelzimmer'),

    (5, '501', 5, 'Einzelzimmer'),
    (5, '502', 5, 'Zweibettzimmer'),
    (5, '503', 5, 'Zweibettzimmer'),
    (5, '504', 5, 'Dreibettzimmer'),
    (5, '505', 5, 'Einzelzimmer'),

    (6, '601', 6, 'Einzelzimmer'),
    (6, '602', 6, 'Zweibettzimmer'),
    (6, '603', 6, 'Zweibettzimmer'),
    (6, '604', 6, 'Dreibettzimmer'),
    (6, '605', 6, 'Einzelzimmer'),

    (7, '701', 7, 'Einzelzimmer'),
    (7, '702', 7, 'Zweibettzimmer'),
    (7, '703', 7, 'Zweibettzimmer'),
    (7, '704', 7, 'Dreibettzimmer'),
    (7, '705', 7, 'Einzelzimmer'),

    (8, '801', 8, 'Einzelzimmer'),
    (8, '802', 8, 'Zweibettzimmer'),
    (8, '803', 8, 'Zweibettzimmer'),
    (8, '804', 8, 'Dreibettzimmer'),
    (8, '805', 8, 'Einzelzimmer'),

    (9, '901', 9, 'Einzelzimmer'),
    (9, '902', 9, 'Zweibettzimmer'),
    (9, '903', 9, 'Zweibettzimmer'),
    (9, '904', 9, 'Dreibettzimmer'),
    (9, '905', 9, 'Einzelzimmer'),

    (10, '1001', 10, 'Einzelzimmer'),
    (10, '1002', 10, 'Zweibettzimmer'),
    (10, '1003', 10, 'Zweibettzimmer'),
    (10, '1004', 10, 'Dreibettzimmer'),
    (10, '1005', 10, 'Einzelzimmer'),

    (11, '1101', 11, 'Einzelzimmer'),
    (11, '1102', 11, 'Zweibettzimmer'),
    (11, '1103', 11, 'Zweibettzimmer'),
    (11, '1104', 11, 'Dreibettzimmer'),
    (11, '1105', 11, 'Einzelzimmer'),

    (12, '1201', 12, 'Einzelzimmer'),
    (12, '1202', 12, 'Zweibettzimmer'),
    (12, '1203', 12, 'Zweibettzimmer'),
    (12, '1204', 12, 'Dreibettzimmer'),
    (12, '1205', 12, 'Einzelzimmer');

GO


/* ============================================================
   9. PATIENTEN
   100 Patienten automatisch erzeugen
   ============================================================ */
INSERT INTO Patienten
(
    VersicherungID,
    ZimmerID,
    Vorname,
    Nachname,
    Geburtsdatum
)
VALUES
(1, 1,  'Hans', 'Müller', '1954-03-12'),
(2, 2,  'Erika', 'Schmidt', '1962-07-21'),
(3, 3,  'Wolfgang', 'Schneider', '1948-11-05'),
(4, 4,  'Gisela', 'Fischer', '1957-02-18'),
(5, 5,  'Rainer', 'Weber', '1965-09-30'),

(1, 6,  'Ingrid', 'Wagner', '1949-06-14'),
(2, 7,  'Dieter', 'Becker', '1958-12-03'),
(3, 8,  'Helga', 'Hoffmann', '1967-04-27'),
(4, 9,  'Manfred', 'Schäfer', '1951-08-19'),
(5, 10, 'Renate', 'Koch', '1960-01-11'),

(1, 11, 'Klaus', 'Bauer', '1946-05-23'),
(2, 12, 'Brigitte', 'Richter', '1959-10-08'),
(3, 13, 'Jürgen', 'Klein', '1963-03-17'),
(4, 14, 'Ursula', 'Wolf', '1955-07-29'),
(5, 15, 'Werner', 'Schröder', '1943-11-16'),

(1, 16, 'Marianne', 'Neumann', '1961-02-04'),
(2, 17, 'Günter', 'Schwarz', '1952-09-12'),
(3, 18, 'Hannelore', 'Zimmermann', '1947-06-25'),
(4, 19, 'Horst', 'Braun', '1956-01-30'),
(5, 20, 'Christa', 'Hartmann', '1964-05-09'),

(1, 21, 'Rudolf', 'Krüger', '1945-08-14'),
(2, 22, 'Monika', 'Lange', '1966-12-22'),
(3, 23, 'Heinz', 'Schmitt', '1950-04-06'),
(4, 24, 'Renate', 'Werner', '1958-10-17'),
(5, 25, 'Friedrich', 'Schmitz', '1942-03-28'),

(1, 26, 'Elisabeth', 'Krause', '1953-07-03'),
(2, 27, 'Joachim', 'Meier', '1962-11-19'),
(3, 28, 'Waltraud', 'Lehmann', '1949-05-11'),
(4, 29, 'Gerhard', 'Schulz', '1957-09-26'),
(5, 30, 'Anneliese', 'Maier', '1944-02-15'),

(1, 31, 'Wilhelm', 'Köhler', '1951-06-08'),
(2, 32, 'Renate', 'Herrmann', '1965-01-24'),
(3, 33, 'Ernst', 'König', '1948-08-31'),
(4, 34, 'Margarete', 'Walter', '1959-12-07'),
(5, 35, 'Karl-Heinz', 'Mayer', '1946-04-13'),

(1, 36, 'Barbara', 'Huber', '1963-10-20'),
(2, 37, 'Fritz', 'Kaiser', '1954-03-05'),
(3, 38, 'Lieselotte', 'Fuchs', '1947-07-18'),
(4, 39, 'Gerd', 'Peters', '1960-11-29'),
(5, 40, 'Johanna', 'Lang', '1952-05-16'),

(1, 41, 'Manfred', 'Jansen', '1956-09-04'),
(2, 42, 'Gertrud', 'Lorenz', '1943-01-27'),
(3, 43, 'Rolf', 'Albrecht', '1961-06-12'),
(4, 44, 'Sigrid', 'Frank', '1950-10-23'),
(5, 45, 'Bernd', 'Simon', '1958-02-09'),

(1, 46, 'Hildegard', 'Bergmann', '1945-08-27'),
(2, 47, 'Dieter', 'Thomas', '1957-04-15'),
(3, 48, 'Marlies', 'Kuhn', '1964-12-01'),
(4, 49, 'Norbert', 'Wirth', '1953-06-19'),
(5, 50, 'Irmgard', 'Busch', '1948-09-07'),

(1, 51, 'Siegfried', 'Franke', '1955-03-22'),
(2, 52, 'Karin', 'Jäger', '1962-07-13'),
(3, 53, 'Reinhard', 'Otto', '1946-11-28'),
(4, 54, 'Bettina', 'Kuhnert', '1960-01-06'),
(5, 55, 'Walter', 'Seidel', '1951-05-24'),

(1, 56, 'Edeltraud', 'Horn', '1944-10-11'),
(2, 57, 'Hermann', 'Berg', '1959-02-26'),
(3, 58, 'Roswitha', 'Reuter', '1966-08-03'),
(4, 59, 'Alfred', 'Kuhn', '1947-12-18'),
(5, 60, 'Marita', 'Reuter', '1954-06-30'),

(1, 1,  'Wolfgang', 'Busse', '1958-03-14'),
(2, 2,  'Elke', 'Hornung', '1963-09-21'),
(3, 3,  'Dieter', 'Brandt', '1950-01-17'),
(4, 4,  'Gabriele', 'Hahn', '1961-04-28'),
(5, 5,  'Kurt', 'Vogel', '1945-07-09'),

(1, 6,  'Marion', 'Winter', '1956-11-05'),
(2, 7,  'Peter', 'Kraus', '1964-02-16'),
(3, 8,  'Sabine', 'Buschmann', '1952-08-23'),
(4, 9,  'Helmut', 'Kramer', '1949-05-07'),
(5, 10, 'Ilse', 'Arnold', '1959-10-31'),

(1, 11, 'Georg', 'Wegner', '1946-03-18'),
(2, 12, 'Christel', 'Böhme', '1965-06-26'),
(3, 13, 'Hugo', 'Graf', '1953-12-09'),
(4, 14, 'Inge', 'Kern', '1948-07-15'),
(5, 15, 'Manfred', 'Pohl', '1957-01-22'),

(1, 16, 'Bruno', 'Körner', '1944-09-13'),
(2, 17, 'Renate', 'Urban', '1960-04-04'),
(3, 18, 'Rainer', 'Sauer', '1955-11-20'),
(4, 19, 'Dagmar', 'Ebert', '1962-03-08'),
(5, 20, 'Alfred', 'Bender', '1950-06-17'),

(1, 21, 'Erwin', 'Köster', '1947-10-29'),
(2, 22, 'Herta', 'Reimann', '1959-05-12'),
(3, 23, 'Lothar', 'Roth', '1954-08-06'),
(4, 24, 'Christa', 'Schuster', '1963-01-25'),
(5, 25, 'Jochen', 'Mertens', '1951-12-14'),

(1, 26, 'Frieda', 'Bach', '1945-04-19'),
(2, 27, 'Harald', 'Seifert', '1958-09-02'),
(3, 28, 'Ute', 'Mohr', '1966-05-27'),
(4, 29, 'Werner', 'Busch', '1949-11-11'),
(5, 30, 'Käthe', 'Engel', '1956-02-03'),

(1, 31, 'Egon', 'Ritter', '1943-07-24'),
(2, 32, 'Martha', 'Hesse', '1961-10-16'),
(3, 33, 'Klaus', 'Hildebrandt', '1953-03-09'),
(4, 34, 'Sophie', 'Reich', '1964-08-22'),
(5, 35, 'Günther', 'Maas', '1950-01-05'),

(1, 36, 'Heinrich', 'Sommer', '1946-05-18'),
(2, 37, 'Brigitte', 'Kramer', '1958-11-03'),
(3, 38, 'Manfred', 'Reimann', '1952-02-14'),
(4, 39, 'Helene', 'Schuster', '1965-09-27'),
(5, 40, 'Gerd', 'Falk', '1949-06-11');

GO
 

/* ============================================================
   AUFENTHALTE
   120 Aufenthalte

   Die ersten 20 sind aktiv.
   Bei abgeschlossenen Aufenthalten liegt das
   Entlassungsdatum immer NACH dem Aufnahmedatum.
   ============================================================ */

WITH Zahlen AS
(
    SELECT TOP 120
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Nr
    FROM sys.objects a
    CROSS JOIN sys.objects b
),
Aufenthaltsdaten AS
(
    SELECT
        Nr,

        ((Nr - 1) % 100) + 1 AS PatientID,

        ((Nr - 1) % 12) + 1 AS StationID,

        DATEADD(
            DAY,
            -((Nr * 13) % 400),
            CAST(GETDATE() AS DATE)
        ) AS AufnahmeDatum

    FROM Zahlen
)
INSERT INTO Aufenthalte
(
    PatientID,
    StationID,
    AufnahmeDatum,
    EntlassungsDatum,
    Status
)
SELECT
    PatientID,
    StationID,
    AufnahmeDatum,

    CASE
        WHEN Nr <= 20 THEN NULL

        ELSE DATEADD(
            DAY,
            3 + (Nr % 15),
            AufnahmeDatum
        )
    END,

    CASE
        WHEN Nr <= 20 THEN 'aktiv'
        ELSE 'abgeschlossen'
    END

FROM Aufenthaltsdaten;

GO

/* ============================================================
   11. STATIONSEINSÄTZE
   90 Einsätze
   ============================================================ */

WITH Zahlen AS
(
    SELECT TOP 90
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Nr
    FROM sys.objects a
    CROSS JOIN sys.objects b
)
INSERT INTO Stationseinsatz
(
    PflegekraftID,
    StationID,
    Datum,
    Schicht
)
SELECT
    ((Nr - 1) % 30) + 1,
    ((Nr - 1) % 12) + 1,

    DATEADD(
        DAY,
        -((Nr - 1) % 30),
        CAST(GETDATE() AS DATE)
    ),

    CASE ((Nr - 1) % 3)
        WHEN 0 THEN 'Frühdienst'
        WHEN 1 THEN 'Spätdienst'
        ELSE 'Nachtdienst'
    END

FROM Zahlen;

GO


/* ============================================================
   12. TERMINE
   150 Termine
   ============================================================ */

WITH Zahlen AS
(
    SELECT TOP 150
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Nr
    FROM sys.objects a
    CROSS JOIN sys.objects b
)
INSERT INTO Termine
(
    PatientID,
    ArztID,
    TerminDatum,
    Status
)
SELECT
    ((Nr - 1) % 100) + 1,
    ((Nr - 1) % 15) + 1,

    DATEADD(
        DAY,
        ((Nr * 3) % 90) - 30,
        CAST(GETDATE() AS DATETIME2)
    ),

    CASE ((Nr - 1) % 10)
        WHEN 0 THEN 'abgesagt'
        WHEN 1 THEN 'geplant'
        WHEN 2 THEN 'geplant'
        ELSE 'durchgeführt'
    END

FROM Zahlen;

GO


/* ============================================================
   13. BEHANDLUNGEN
   160 Behandlungen
   ============================================================ */

WITH Zahlen AS
(
    SELECT TOP 160
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Nr
    FROM sys.objects a
    CROSS JOIN sys.objects b
)
INSERT INTO Behandlungen
(
    PatientID,
    ArztID,
    Beschreibung,
    Datum
)
SELECT
    ((Nr - 1) % 100) + 1,
    ((Nr - 1) % 15) + 1,

    CASE ((Nr - 1) % 10)
        WHEN 0 THEN 'Allgemeine Untersuchung'
        WHEN 1 THEN 'Blutuntersuchung'
        WHEN 2 THEN 'Kontrolluntersuchung'
        WHEN 3 THEN 'Medikamentöse Behandlung'
        WHEN 4 THEN 'Wundversorgung'
        WHEN 5 THEN 'Nachuntersuchung'
        WHEN 6 THEN 'Kardiologische Untersuchung'
        WHEN 7 THEN 'Neurologische Untersuchung'
        WHEN 8 THEN 'Orthopädische Untersuchung'
        ELSE 'Chirurgische Behandlung'
    END,

    DATEADD(
        DAY,
        -((Nr * 5) % 300),
        CAST(GETDATE() AS DATETIME2)
    )

FROM Zahlen;

GO


/* ============================================================
   14. MEDIKAMENTE
   ============================================================ */

INSERT INTO Medikamente
(
    Name,
    Beschreibung,
    PZN
)
VALUES
    ('Paracetamol 500 mg', 'Schmerzmittel und fiebersenkendes Medikament', '01234567'),
    ('Ibuprofen 400 mg', 'Schmerzmittel und entzündungshemmendes Medikament', '01234568'),
    ('Amoxicillin 1000 mg', 'Antibiotikum', '01234569'),
    ('Metformin 500 mg', 'Medikament zur Behandlung von Diabetes', '01234570'),
    ('Ramipril 5 mg', 'Blutdrucksenkendes Medikament', '01234571'),
    ('Bisoprolol 5 mg', 'Betablocker', '01234572'),
    ('Atorvastatin 20 mg', 'Cholesterinsenkendes Medikament', '01234573'),
    ('Pantoprazol 40 mg', 'Magenschutz', '01234574'),
    ('ASS 100 mg', 'Thrombozytenaggregationshemmer', '01234575'),
    ('Marcumar', 'Gerinnungshemmendes Medikament', '01234576'),
    ('Novaminsulfon 500 mg', 'Schmerzmittel', '01234577'),
    ('Cefuroxim 500 mg', 'Antibiotikum', '01234578'),
    ('Furosemid 40 mg', 'Entwässerndes Medikament', '01234579'),
    ('Amlodipin 5 mg', 'Blutdrucksenker', '01234580'),
    ('L-Thyroxin 50 µg', 'Schilddrüsenhormon', '01234581'),
    ('Prednisolon 20 mg', 'Kortisonpräparat', '01234582'),
    ('Enoxaparin 40 mg', 'Gerinnungshemmer', '01234583'),
    ('Salbutamol', 'Bronchienerweiterndes Medikament', '01234584'),
    ('Insulin', 'Medikament zur Behandlung von Diabetes', '01234585'),
    ('Morphin', 'Starkes Schmerzmittel', '01234586'),
    ('Ondansetron', 'Medikament gegen Übelkeit', '01234587'),
    ('Heparin', 'Gerinnungshemmer', '01234588'),
    ('Diclofenac 50 mg', 'Entzündungshemmendes Schmerzmittel', '01234589'),
    ('Doxycyclin 100 mg', 'Antibiotikum', '01234590'),
    ('Candesartan 8 mg', 'Blutdrucksenker', '01234591'),
    ('Ramipril 10 mg', 'Blutdrucksenker', '01234592'),
    ('Bisoprolol 10 mg', 'Betablocker', '01234593'),
    ('Simvastatin 20 mg', 'Cholesterinsenkendes Medikament', '01234594'),
    ('Omeprazol 20 mg', 'Magenschutz', '01234595'),
    ('Metoprolol 50 mg', 'Betablocker', '01234596');

GO


/* ============================================================
   15. MEDIKAMENTENVERORDNUNGEN
   120 Verordnungen
   ============================================================ */

WITH Zahlen AS
(
    SELECT TOP 120
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Nr
    FROM sys.objects a
    CROSS JOIN sys.objects b
)
INSERT INTO Medikamentenverordnungen
(
    BehandlungID,
    MedikamentID,
    Dosierung,
    StartDatum,
    EndDatum
)
SELECT
    ((Nr - 1) % 160) + 1,
    ((Nr - 1) % 30) + 1,

    CASE ((Nr - 1) % 5)
        WHEN 0 THEN '1-0-1'
        WHEN 1 THEN '1-1-1'
        WHEN 2 THEN '0-0-1'
        WHEN 3 THEN '1-0-0'
        ELSE '0-1-0'
    END,

    DATEADD(
        DAY,
        -((Nr * 4) % 100),
        CAST(GETDATE() AS DATE)
    ),

    DATEADD(
        DAY,
        -((Nr * 4) % 100) + 14,
        CAST(GETDATE() AS DATE)
    )

FROM Zahlen;

GO


/* ============================================================
   16. DIAGNOSEN
   ============================================================ */

INSERT INTO Diagnosen
(
    Bezeichnung,
    ICDCode
)
VALUES
    ('Essentielle Hypertonie', 'I10'),
    ('Diabetes mellitus Typ 2', 'E11'),
    ('Akuter Myokardinfarkt', 'I21'),
    ('Herzinsuffizienz', 'I50'),
    ('Vorhofflimmern', 'I48'),
    ('Pneumonie', 'J18'),
    ('Asthma bronchiale', 'J45'),
    ('Chronisch obstruktive Lungenerkrankung', 'J44'),
    ('Akute Appendizitis', 'K35'),
    ('Gastritis', 'K29'),
    ('Gastroösophageale Refluxkrankheit', 'K21'),
    ('Schlaganfall', 'I63'),
    ('Epilepsie', 'G40'),
    ('Migräne', 'G43'),
    ('Arthrose des Kniegelenks', 'M17'),
    ('Rückenschmerzen', 'M54'),
    ('Oberschenkelhalsfraktur', 'S72'),
    ('Radiusfraktur', 'S52'),
    ('Schilddrüsenunterfunktion', 'E03'),
    ('Anämie', 'D64');

GO


/* ============================================================
   17. BEHANDLUNGSDIAGNOSEN
   Mehrere Diagnosen können einer Behandlung zugeordnet werden.
   ============================================================ */

WITH Zahlen AS
(
    SELECT TOP 220
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Nr
    FROM sys.objects a
    CROSS JOIN sys.objects b
)
INSERT INTO Behandlungsdiagnosen
(
    BehandlungID,
    DiagnoseID
)
SELECT DISTINCT
    ((Nr - 1) % 160) + 1,
    ((Nr - 1) % 20) + 1
FROM Zahlen;

GO


/* ============================================================
   18. KONTROLLE
   ============================================================ */

SELECT 'Versicherungen' AS Tabelle, COUNT(*) AS Anzahl FROM Versicherungen

UNION ALL

SELECT 'Abteilungen', COUNT(*) FROM Abteilungen

UNION ALL

SELECT 'Aerzte', COUNT(*) FROM Aerzte

UNION ALL

SELECT 'Pflegepersonal', COUNT(*) FROM Pflegepersonal

UNION ALL

SELECT 'Stationen', COUNT(*) FROM Stationen

UNION ALL

SELECT 'Zimmer', COUNT(*) FROM Zimmer

UNION ALL

SELECT 'Patienten', COUNT(*) FROM Patienten

UNION ALL

SELECT 'Aufenthalte', COUNT(*) FROM Aufenthalte

UNION ALL

SELECT 'Stationseinsatz', COUNT(*) FROM Stationseinsatz

UNION ALL

SELECT 'Termine', COUNT(*) FROM Termine

UNION ALL

SELECT 'Behandlungen', COUNT(*) FROM Behandlungen

UNION ALL

SELECT 'Medikamente', COUNT(*) FROM Medikamente

UNION ALL

SELECT 'Medikamentenverordnungen', COUNT(*) FROM Medikamentenverordnungen

UNION ALL

SELECT 'Diagnosen', COUNT(*) FROM Diagnosen

UNION ALL

SELECT 'Behandlungsdiagnosen', COUNT(*) FROM Behandlungsdiagnosen;

GO

