
# Dynamic Management

Microsoft SQL Server stellt sogenannte **Dynamic Management Views (DMV)** und **Dynamic Management Functions (DMF)** zur Verfügung.

Sie werden insbesondere für folgende Aufgaben eingesetzt:
- Monitoring
- Performanceanalyse
- Fehlerdiagnose
- Überwachung von Verbindungen
- Erkennung von Sperren und Blockierungen
- Überwachung von Transaktionen
- Ressourcenanalyse

Damit kann man unter anderem folgende Informationen abfragen:

- Offene Verbindungen (Connections)
- Angemeldete Sitzungen (Sessions)
- Aktuell ausgeführte SQL-Anweisungen (Requests)
- Offene und laufende Transaktionen (Transactions)
- Sperren auf Datenbankobjekten (Locks)
- Gegenseitige Blockierungen (Blocking)
- Verklemmungen (Deadlocks)
- Wartezustände (Waits)
- CPU-Auslastung und Speicherverbrauch

## Übersicht der wichtigsten Systemansichten

| Ansicht | Beschreibung |
|---|---|
| sys.dm_exec_sessions | Aktive Sitzungen |
| sys.dm_exec_connections | Bestehende Verbindungen |
| sys.dm_exec_requests | Aktuell ausgeführte Anfragen |
| sys.dm_exec_query_stats | Statistiken zwischengespeicherter Abfragen |
| sys.dm_tran_locks | Aktuelle Sperren |
| sys.dm_tran_active_transactions | Aktive Transaktionen |
| sys.dm_tran_session_transactions | Zuordnung von Transaktionen zu Sitzungen |
| sys.dm_tran_database_transactions | Transaktionen auf Datenbankebene |
| sys.dm_os_wait_stats | Wartestatistiken |
| sys.dm_os_waiting_tasks | Wartende Aufgaben |
| sys.dm_os_sys_info | Systeminformationen |
| sys.dm_os_process_memory | Speicherverbrauch des SQL Servers |
| sys.dm_db_index_usage_stats | Nutzungsstatistiken von Indizes |
| sys.dm_db_partition_stats | Speicherbedarf und ungefähre Zeilenanzahl |

## Alle Dynamic Management Views anzeigen

```SQL
SELECT name
FROM sys.system_views
WHERE schema_id = SCHEMA_ID('sys')
  AND name LIKE 'dm[_]%'
ORDER BY name;
```