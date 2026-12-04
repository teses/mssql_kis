
# Transaktionen

Was ist eine Transaktion?
Eine Transaktion ist eine logische Arbeitseinheit innerhalb einer Datenbank, die aus einer oder mehreren SQL-Anweisungen besteht.

Dabei gilt grundsätzlich das Alles-oder-nichts-Prinzip.

Ein klassisches Beispiel ist eine Banküberweisung:

![alt text](transactions.jpg)

Ohne eine gemeinsame Transaktion könnte beispielsweise das Geld vom ersten Konto abgebucht werden, während die Gutschrift auf dem zweiten Konto aufgrund eines Fehlers nicht stattfindet.


## Die ACID-Eigenschaften

Transaktionen basieren auf dem sogenannten ACID-Prinzip.

| Eigenschaft | Deutsch | Bedeutung |
|---|---|---|
| Atomicity | Atomarität | Alle Änderungen oder keine |
| Consistency | Konsistenz | Die Datenbank bleibt in einem gültigen Zustand |
| Isolation | Isolation | Parallele Transaktionen werden entsprechend dem Isolation Level voneinander abgeschirmt |
| Durability | Dauerhaftigkeit | Bestätigte Änderungen bleiben dauerhaft erhalten |

## Die wichtigsten SQL-Befehle

| SQL-Befehl | Bedeutung |
|---|---|
| `BEGIN TRANSACTION` | Startet eine Transaktion |
| `COMMIT TRANSACTION` | Bestätigt die Transaktion |
| `ROLLBACK TRANSACTION` | Macht die Änderungen rückgängig |
| `SAVE TRANSACTION` | Erstellt einen Sicherungspunkt |
| `@@TRANCOUNT` | Anzahl der offenen Transaktionsebenen der Sitzung |
| `XACT_STATE()` | Ermittelt den Zustand der Transaktion |

## Ablauf einer Transaktion

![alt text](transactions_ablauf.jpg)


## Transaktionsarten in MSSQL

- Autocommit-Transaktionen
- Explizite Transaktionen
- Implizite Transaktionen

### Autocommit-Transaktionen

Das ist die Standardeinstellung in MSSQL. Jede einzelne SQL-Anweisung wird als eigene Transaktion behandelt.

```SQL
UPDATE dbo.Konten
SET Kontostand = 1500
WHERE KontoID = 1;
```

Bei erfolgreicher Ausführung wird die Änderung automatisch bestätigt.

### Explizite Transaktionen

Der Entwickler bestimmt selbst den Beginn und das Ende einer Transaktion.

```SQL
BEGIN TRANSACTION;

UPDATE dbo.Konten
SET Kontostand = 1500
WHERE KontoID = 1;

COMMIT TRANSACTION;
```

### Implizite Transaktionen

SQL Server startet bei bestimmten Anweisungen automatisch eine Transaktion. Diese muss jedoch manuell beendet werden.

```SQL
SET IMPLICIT_TRANSACTIONS ON;

UPDATE dbo.Konten
SET Kontostand = 1500
WHERE KontoID = 1;

COMMIT TRANSACTION;

SET IMPLICIT_TRANSACTIONS OFF;
```

