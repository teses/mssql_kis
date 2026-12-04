

-- infos
-- Transaktionsstatus = 2 
/*
• 0: Transaktion ist noch nicht vollständig initialisiert.
• 1: Transaktion ist initialisiert, aber noch nicht gestartet.
• 2: Transaktion ist aktiv.
• 3: Transaktion ist beendet (bei schreibgeschützten / Read-only-Transaktionen).
• 4: Commit-Prozess für eine verteilte Transaktion wurde gestartet.
• 5: Transaktion ist vorbereitet und wartet auf Auflösung.
• 6: Transaktion wurde committed.
• 7: Rollback der Transaktion läuft.
• 8: Rollback der Transaktion ist abgeschlossen.
*/
SELECT
    s.session_id AS SessionID,
    s.login_name AS Anmeldung,
    s.host_name AS Rechner,
    s.program_name AS Programm,
    s.status AS Sitzungsstatus,
    t.transaction_id AS TransaktionsID,
    t.transaction_begin_time AS Beginn,
    DATEDIFF(MINUTE, t.transaction_begin_time, GETDATE()) AS AlterInMinuten,
    t.transaction_state AS Transaktionsstatus
FROM sys.dm_tran_active_transactions AS t
INNER JOIN sys.dm_tran_session_transactions AS st
    ON st.transaction_id = t.transaction_id
INNER JOIN sys.dm_exec_sessions AS s
    ON s.session_id = st.session_id
WHERE s.is_user_process = 1
  AND st.is_user_transaction = 1
ORDER BY t.transaction_begin_time, s.session_id;

