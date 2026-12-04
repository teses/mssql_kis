
# Catalog Views (Katalogansichten)

Beschreiben die Struktur und Konfiguration von Datenbankobjekten

## Wichtige Catalog Views

| Ansicht | Beschreibung |
|---|---|
| sys.objects | Datenbankobjekte |
| sys.tables | Benutzertabellen |
| sys.columns | Tabellenspalten |
| sys.types | Datentypen |
| sys.schemas | Schemas |
| sys.views | Views |
| sys.indexes | Indizes |
| sys.index_columns | Spalten eines Index |
| sys.foreign_keys | Fremdschlüssel |
| sys.foreign_key_columns | Spalten einer Fremdschlüsselbeziehung |
| sys.key_constraints | PRIMARY KEY und UNIQUE |
| sys.check_constraints | CHECK-Constraints |
| sys.default_constraints | DEFAULT-Constraints |
| sys.identity_columns | Identity-Spalten |
| sys.triggers | Trigger |
| sys.procedures | Stored Procedures |
| sys.sql_modules | SQL-Definitionen von Modulen |
| sys.databases | Datenbanken der Instanz |
| sys.database_principals | Datenbankbenutzer und Rollen |
| sys.database_permissions | Datenbankberechtigungen |

## Alle sys-Ansichten anzeigen

```SQL
SELECT name
FROM sys.system_views
WHERE schema_id = SCHEMA_ID('sys')
ORDER BY name;
```

## Beziehungen zwischen den Systemansichten

Die Systemansichten können wie gewöhnliche Tabellen über JOIN miteinander verknüpft werden.

Eine besonders wichtige Rolle spielt dabei die object_id. Sie identifiziert ein Datenbankobjekt innerhalb einer Datenbank.

![alt text](erm_sys_catalog.jpg)

