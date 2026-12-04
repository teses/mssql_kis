

-- Offene Verbindungen anzeigen  (Connections)
SELECT *
FROM sys.dm_exec_connections;

SELECT
    session_id,
    connect_time,
    net_transport,
    protocol_type,
    client_net_address,
    client_tcp_port,
    auth_scheme
FROM sys.dm_exec_connections;

-- Angemeldete Sitzungen anzeigen (Sessions)
SELECT
    session_id,
    login_name,
    host_name,
    program_name,
    login_time,
    status,
    cpu_time,
    memory_usage,
    open_transaction_count
FROM sys.dm_exec_sessions
WHERE is_user_process = 1;


-- Aktuell ausgeführte SQL-Anweisungen anzeigen (Requests)
SELECT
    r.session_id,
    DB_NAME(r.database_id) AS Datenbank,
    r.status,
    r.command,
    r.start_time,
    r.cpu_time,
    r.total_elapsed_time,
    t.text AS SQLText
FROM sys.dm_exec_requests AS r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) AS t
WHERE r.session_id <> @@SPID;

-- Offene Transaktionen anzeigen (Transactions)
SELECT *
FROM sys.dm_tran_active_transactions;

-- Verknüpfung mit Sessions
SELECT
    s.session_id,
    s.login_name,
    s.host_name,
    t.transaction_id,
    t.name,
    t.transaction_begin_time,
    DATEDIFF(SECOND, t.transaction_begin_time, GETDATE())
        AS DauerInSekunden,
    t.transaction_type,
    t.transaction_state
FROM sys.dm_tran_active_transactions AS t
INNER JOIN sys.dm_tran_session_transactions AS st
    ON t.transaction_id = st.transaction_id
INNER JOIN sys.dm_exec_sessions AS s
    ON st.session_id = s.session_id
WHERE s.is_user_process = 1;


-- Aktuelle Sperren (Locks) anzeigen
SELECT
    request_session_id AS SessionID,
    DB_NAME(resource_database_id) AS Datenbank,
    resource_type,
    resource_description,
    request_mode,
    request_status
FROM sys.dm_tran_locks
WHERE resource_database_id = DB_ID();

-- Blockierte Sitzungen anzeigen
SELECT
    session_id,
    blocking_session_id,
    DB_NAME(database_id) AS Datenbank,
    status,
    wait_type,
    wait_time,
    wait_resource
FROM sys.dm_exec_requests
WHERE blocking_session_id > 0;

-- Anzahl offener Transaktionen ermitteln

-- Für die eigene Sitzung:
SELECT @@TRANCOUNT AS OffeneTransaktionen;


-- Für alle Benutzersitzungen:
SELECT
    session_id,
    login_name,
    status,
    open_transaction_count
FROM sys.dm_exec_sessions
WHERE open_transaction_count > 0
AND is_user_process = 1;


-- Einfache Überwachung mit sp_who und sp_who2
SQL Server besitzt auch fertige Systemprozeduren.
EXEC sp_who;


EXEC sp_who2;


Nur aktive Prozesse anzeigen:
EXEC sp_who2 'ACTIVE';
