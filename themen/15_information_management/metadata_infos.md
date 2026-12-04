# Systeminformationen und Metadaten

Microsoft SQL Server stellt mit `INFORMATION_SCHEMA` und `sys` zwei Systemschemas zur Verfügung, über die Informationen über die Struktur, Konfiguration und den Zustand einer Datenbank abgefragt werden können.

Genau genommen handelt es sich dabei nicht um einzelne Tabellen, sondern um **Schemas**, **die zahlreiche Systemansichten (System Views)** enthalten.

Diese Ansichten ermöglichen es, Informationen über eine Datenbank mithilfe gewöhnlicher SQL-Abfragen auszulesen.

## Was sind Metadaten?

Metadaten sind **Daten über Daten**. Sie beschreiben beispielsweise den Aufbau einer Datenbank, ohne dabei die eigentlichen Nutzdaten zu enthalten.

Dazu gehören:
- Namen von Tabellen und Spalten
- Datentypen und Feldlängen
- Primärschlüssel und Fremdschlüssel
- Constraints und Standardwerte
- Indizes
- Views
- Stored Procedures
- Trigger
- Benutzer und Berechtigungen
- Erstellungs- und Änderungszeitpunkte von Datenbankobjekten
 
![alt text](nutzdaten_metadaten.jpg)

## Unterschied zwischen INFORMATION_SCHEMA und sys

| Eigenschaft | INFORMATION_SCHEMA | sys |
|---|---|---|
| Grundlage | ISO-/ANSI-SQL-Standard | Microsoft SQL Server |
| Datenbankübergreifend portierbar | Weitgehend | Nein |
| Informationsumfang | Grundlegende Metadaten | Umfangreiche Systeminformationen |
| Tabellen und Spalten | Ja | Ja |
| Constraints | Ja | Ja |
| Indizes | Nein | Ja |
| Trigger | Nein | Ja |
| Identity-Spalten | Keine direkten Informationen | Ja |
| Laufende Verbindungen | Nein | Ja |
| Laufende Transaktionen | Nein | Ja |
| Performanceinformationen | Nein | Ja |
| Typischer Einsatz | Analyse der Datenbankstruktur | Administration und detaillierte Analyse |

## Weitere Infos

- [Das INFORMATION_SCHEMA](information_schema.md)
- Das sys Schema
  - [Catalog Views (Katalogansichten)](sys_catalog_view.md)
  - [Dynamic Management Views (DMVs)](sys_dynamic_management_view.md)