
# Das INFORMATION_SCHEMA

Das Schema INFORMATION_SCHEMA basiert auf dem SQL-Standard und ermöglicht einen weitgehend datenbankunabhängigen Zugriff auf Metadaten.

Ähnliche Ansichten findet man beispielsweise auch in MySQL, MariaDB und PostgreSQL.

## Wichtige Systemansichten

| Ansicht | Beschreibung |
|---|---|
| TABLES | Tabellen und Views |
| COLUMNS | Spalten und Datentypen |
| VIEWS | Informationen über Views |
| SCHEMATA | Vorhandene Schemas |
| TABLE_CONSTRAINTS | Constraints einer Tabelle |
| CHECK_CONSTRAINTS | CHECK-Bedingungen |
| KEY_COLUMN_USAGE | Verwendung von Schlüsselspalten |
| REFERENTIAL_CONSTRAINTS | Fremdschlüsselbeziehungen |
| CONSTRAINT_COLUMN_USAGE | Spalten, die von Constraints verwendet werden |
| ROUTINES | Stored Procedures und Funktionen |
| PARAMETERS | Parameter von Routinen |
| TABLE_PRIVILEGES | Tabellenberechtigungen |
| COLUMN_PRIVILEGES | Spaltenberechtigungen |


## Alle INFORMATION_SCHEMA-Ansichten anzeigen

```SQL
SELECT name
FROM sys.system_views
WHERE schema_id = SCHEMA_ID('INFORMATION_SCHEMA')
ORDER BY name;
```