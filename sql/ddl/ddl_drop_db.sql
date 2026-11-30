-- Wichtig! Nicht mit der Datenbank selbst verbunden sein
USE master;
GO

-- Schließt alle Verbindungen sofort und versetzt die DB in den Einzelbenutzermodus
-- WITH ROLLBACK IMMEDIATE beendet bestehende Verbindungen und rollt noch offene Transaktionen zurück.
ALTER DATABASE KrankenhausDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

-- Löscht die Datenbank und die physischen Dateien vom Datenträger
DROP DATABASE KrankenhausDB;
GO

CREATE DATABASE KrankenhausDB;
GO