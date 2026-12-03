

INSERT INTO RegexDemo
    (Name, PLZ, Email, Telefon, ICDCode)
VALUES
    -- 01-10: Überwiegend gültige Datensätze
    (N'Thomas Wagner', '10115', 'thomas@beispiel.de', '030-1234567', 'E11.9'),
    (N'Sabine Hoffmann', '20095', 'sabine@test.de', '040-9876543', 'J45.0'),
    (N'Michael Schulz', '80331', 'michael@mail.de', '089-123456', 'I10'),
    (N'Julia Becker', '50667', 'julia@example.com', '0221-456789', 'A09'),
    (N'Andreas Koch', '60311', 'andreas@test.de', '069-123456', 'M54.5'),
    (N'Sandra Richter', '70173', 'sandra@mail.de', '0711-456789', 'F32.1'),
    (N'Martin Wolf', '44135', 'martin@example.org', '0231-987654', 'K21.0'),
    (N'Claudia Klein', '45127', 'claudia@test.de', '0201-123456', 'R51'),
    (N'Stefan Neumann', '40213', 'stefan@mail.de', '0211-123456', 'G43.0'),
    (N'Monika Schwarz', '28195', 'monika@test.de', '0421-987654', 'B34.9'),

    -- 11-20: Fehlerhafte Postleitzahlen
    (N'Frank Braun', '123', 'frank@test.de', '01721234567', 'E11'),
    (N'Petra Zimmermann', '1234', 'petra@test.de', '01721234567', 'I10'),
    (N'Oliver Krüger', '123456', 'oliver@test.de', '01721234567', 'J45'),
    (N'Nicole Hartmann', 'ABCDE', 'nicole@test.de', '01721234567', 'A09'),
    (N'Daniel Lange', '12A45', 'daniel@test.de', '01721234567', 'E11.9'),
    (N'Andrea Werner', '12-45', 'andrea@test.de', '01721234567', 'I10'),
    (N'Christian Schmitz', '12 45', 'christian@test.de', '01721234567', 'J45'),
    (N'Katrin Krause', ' 12345', 'katrin@test.de', '01721234567', 'A09'),
    (N'Markus Lehmann', '12345 ', 'markus@test.de', '01721234567', 'E11'),
    (N'Simone Schmid', '', 'simone@test.de', '01721234567', 'I10'),

    -- 21-30: Unterschiedliche E-Mail-Adressen
    (N'Ralf Schulze', '46535', 'ralf.schulze@test.de', '02064123456', 'E11'),
    (N'Heike Maier', '46535', 'heike_maier@test.de', '02064123456', 'E11'),
    (N'Bernd Köhler', '46535', 'bernd+newsletter@test.de', '02064123456', 'E11'),
    (N'Tanja Herrmann', '46535', 'tanja@test.co.uk', '02064123456', 'E11'),
    (N'Jens König', '46535', 'jens.test.de', '02064123456', 'E11'),
    (N'Silke Walter', '46535', 'silke@', '02064123456', 'E11'),
    (N'Uwe Mayer', '46535', '@test.de', '02064123456', 'E11'),
    (N'Birgit Huber', '46535', 'birgit@@test.de', '02064123456', 'E11'),
    (N'Holger Kaiser', '46535', 'holger@test', '02064123456', 'E11'),
    (N'Anja Fuchs', '46535', 'anja fuchs@test.de', '02064123456', 'E11'),

    -- 31-40: Unterschiedliche Telefonnummern
    (N'Dirk Peters', '47051', 'dirk@test.de', '+49 203 123456', 'I10'),
    (N'Elke Lang', '47051', 'elke@test.de', '+49203123456', 'I10'),
    (N'Sven Scholz', '47051', 'sven@test.de', '0049 203 123456', 'I10'),
    (N'Ines Möller', '47051', 'ines@test.de', '0203/123456', 'I10'),
    (N'Jörg Weiß', '47051', 'joerg@test.de', '(0203) 123456', 'I10'),
    (N'Kerstin Jung', '47051', 'kerstin@test.de', '0172-1234567', 'I10'),
    (N'Kai Hahn', '47051', 'kai@test.de', '0172 1234567', 'I10'),
    (N'Nicole Keller', '47051', 'nicole@test.de', '123', 'I10'),
    (N'Torsten Vogel', '47051', 'torsten@test.de', 'ABC123456', 'I10'),
    (N'Britta Roth', '47051', 'britta@test.de', 'Keine Nummer', 'I10'),

    -- 41-50: Unterschiedliche ICD-Codes
    (N'Peter Frank', '45127', 'peter@test.de', '0201123456', 'A00'),
    (N'Anna Berger', '45127', 'anna@test.de', '0201123456', 'B20'),
    (N'Max Winkler', '45127', 'max@test.de', '0201123456', 'C50.9'),
    (N'Lisa Lorenz', '45127', 'lisa@test.de', '0201123456', 'D50.0'),
    (N'Paul Ludwig', '45127', 'paul@test.de', '0201123456', 'E11.90'),
    (N'Klaus Baumann', '45127', 'klaus@test.de', '0201123456', '123'),
    (N'Erika Simon', '45127', 'erika@test.de', '0201123456', 'ABC'),
    (N'Robert Kraus', '45127', 'robert@test.de', '0201123456', 'A1'),
    (N'Maria Böhm', '45127', 'maria@test.de', '0201123456', 'AA123'),
    (N'Anton Schuster', '45127', 'anton@test.de', '0201123456', 'e11.9'),

    -- 51-60: Namen mit Umlauten und Sonderzeichen
    (N'Jürgen Müller', '01234', 'juergen@test.de', '0351123456', 'M54'),
    (N'Björn Jäger', '01234', 'bjoern@test.de', '0351123456', 'M54'),
    (N'Günther König', '01234', 'guenther@test.de', '0351123456', 'M54'),
    (N'Özlem Yılmaz', '01234', 'oezlem@test.de', '0351123456', 'M54'),
    (N'François Dupont', '01234', 'francois@test.fr', '0351123456', 'M54'),
    (N'José García', '01234', 'jose@test.es', '0351123456', 'M54'),
    (N'Patrick O''Connor', '01234', 'patrick@test.ie', '0351123456', 'M54'),
    (N'Anne-Marie Weber', '01234', 'anne@test.de', '0351123456', 'M54'),
    (N'Karl-Heinz Groß', '01234', 'karl@test.de', '0351123456', 'M54'),
    (N'Anna Maria von Berg', '01234', 'anna@test.de', '0351123456', 'M54'),

    -- 61-70: Fehlerhafte Namen
    (N'Peter123', '46535', 'peter@test.de', '02064123456', 'A09'),
    (N'123456', '46535', 'nummer@test.de', '02064123456', 'A09'),
    (N'Max_Mustermann', '46535', 'max@test.de', '02064123456', 'A09'),
    (N'Lisa@Weber', '46535', 'lisa@test.de', '02064123456', 'A09'),
    (N'Paul!Fischer', '46535', 'paul@test.de', '02064123456', 'A09'),
    (N'Klaus#Becker', '46535', 'klaus@test.de', '02064123456', 'A09'),
    (N'  Thomas Wagner', '46535', 'thomas@test.de', '02064123456', 'A09'),
    (N'Anna Meier  ', '46535', 'anna@test.de', '02064123456', 'A09'),
    (N'Max   Schmidt', '46535', 'max@test.de', '02064123456', 'A09'),
    (N'', '46535', 'leer@test.de', '02064123456', 'A09'),

    -- 71-80: Internationale Telefonnummern
    (N'John Smith', '12345', 'john@test.com', '+1 212 555 1234', 'J45'),
    (N'James Wilson', '12345', 'james@test.uk', '+44 20 12345678', 'J45'),
    (N'Pierre Martin', '12345', 'pierre@test.fr', '+33 1 23456789', 'J45'),
    (N'Mario Rossi', '12345', 'mario@test.it', '+39 06 12345678', 'J45'),
    (N'Jan Kowalski', '12345', 'jan@test.pl', '+48 22 1234567', 'J45'),
    (N'Hans Gruber', '12345', 'hans@test.at', '+43 1 1234567', 'J45'),
    (N'Beat Meier', '12345', 'beat@test.ch', '+41 44 1234567', 'J45'),
    (N'Pieter Jansen', '12345', 'pieter@test.nl', '+31 20 1234567', 'J45'),
    (N'Erik Hansen', '12345', 'erik@test.dk', '+45 12345678', 'J45'),
    (N'Carlos Lopez', '12345', 'carlos@test.es', '+34 912345678', 'J45'),

    -- 81-90: Sonderfälle bei E-Mail-Adressen
    (N'Ben Sommer', '10115', 'BEN@TEST.DE', '030123456', 'R51'),
    (N'Lena Winter', '10115', 'lena@sub.test.de', '030123456', 'R51'),
    (N'Leon Herbst', '10115', 'leon123@test.de', '030123456', 'R51'),
    (N'Mia Frühling', '10115', 'mia..test@test.de', '030123456', 'R51'),
    (N'Noah Busch', '10115', '.noah@test.de', '030123456', 'R51'),
    (N'Emma Stein', '10115', 'emma@test..de', '030123456', 'R51'),
    (N'Finn Berg', '10115', 'finn@test.c', '030123456', 'R51'),
    (N'Sofia Graf', '10115', 'sofia@test.123', '030123456', 'R51'),
    (N'Lukas Brandt', '10115', ' lukas@test.de', '030123456', 'R51'),
    (N'Hannah Otto', '10115', 'hannah@test.de ', '030123456', 'R51'),

    -- 91-100: NULL, Leerzeichen und weitere Sonderfälle
    (N'Felix Sommer', NULL, 'felix@test.de', '01721234567', 'E11'),
    (N'Laura Winter', '46535', NULL, '01721234567', 'E11'),
    (N'Tim Herbst', '46535', 'tim@test.de', NULL, 'E11'),
    (N'Sarah Jung', '46535', 'sarah@test.de', '01721234567', NULL),
    (NULL, '46535', 'unbekannt@test.de', '01721234567', 'E11'),
    (N'David Engel', '', '', '', ''),
    (N'Lea Seidel', '     ', '   ', '   ', '   '),
    (N'Jonas Beck', '00000', 'jonas@test.de', '0000000000', 'A00'),
    (N'Marie Busch', '99999', 'marie@test.de', '9999999999', 'Z99.9'),
    (N'Test Test', 'ABCDE', 'ungueltig', 'XYZ', '???');


    