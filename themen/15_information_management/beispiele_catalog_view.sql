

-- Alle Datenbanken anzeigen
SELECT
    name,
    create_date,
    state_desc,
    recovery_model_desc
FROM sys.databases;

-- Erstellungs- und Änderungsdatum von Tabellen
SELECT
    name,
    create_date,
    modify_date
FROM sys.tables
ORDER BY create_date DESC;

-- Fremdschlüssel und referenzielle Integrität
SELECT
    name AS Fremdschluessel,
    OBJECT_NAME(parent_object_id) AS Tabelle,
    OBJECT_NAME(referenced_object_id) AS ReferenzierteTabelle,
    delete_referential_action_desc AS OnDelete,
    update_referential_action_desc AS OnUpdate,
    is_disabled,
    is_not_trusted
FROM sys.foreign_keys;

-- Tabellen und ihre Spalten in der aktuellen Datenbank anzeigen
SELECT
    s.name        AS SchemaName,
    t.name        AS Tabelle,
    c.name        AS Spalte,
    dt.name       AS Datentyp,
    c.is_nullable AS NullErlaubt
FROM sys.tables AS t

-- Schema der Tabelle zuordnen
INNER JOIN sys.schemas AS s
    ON t.schema_id = s.schema_id

-- Spalten der jeweiligen Tabelle zuordnen
INNER JOIN sys.columns AS c
    ON t.object_id = c.object_id

-- Datentyp der jeweiligen Spalte zuordnen
INNER JOIN sys.types AS dt
    ON c.user_type_id = dt.user_type_id

WHERE t.is_ms_shipped = 0
ORDER BY s.name, t.name, c.column_id;