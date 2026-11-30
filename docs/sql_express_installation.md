

## Installation SQL Express

Installationsdatei: `SQL2025-SSEI-Expr.exe`

1. Basic Installation wählen
2. Standardpfad behalten: `C:\Program Files\Microsoft SQL Server`

Nach der Installation sollten folgende Einstellungen gelten:

```
Instance Name: SQLEXPRESS
Connection String: Server=localhost\SQLEXPRESS;Database=master;Trusted_Connection=True;
Media Folder: C:\SQL2025\Express_DEU
```
Installationsfenster kann geschlossen werden

### Prüfen, ob SQL Server läuft

```powershell
PS> Get-Service | Where-Object {$_.Name -like "*SQL*"}
```

## Nach der installation TCP/IP aktivieren

Für den lokalen Zugriff über Shared Memory ist TCP/IP nicht zwingend erforderlich. Für Verbindungen aus anderen Anwendungen oder von anderen Rechnern ist die Aktivierung jedoch sinnvoll.

SQL Server Configuration Manager öffnen

```
SQL Server-Netzwerkkonfiguration
  └── Protokolle für SQLEXPRESS
       └── TCP/IP
```

- aktivieren
- Port setzen unter Eigenschaften -> IP Addresses -> IPALL
  - dynamische TCP-Ports leeren
  - TCP-Port auf 1433 setzen

Serverdienst neu starten

```powershell
Restart-Service -Name 'MSSQL$SQLEXPRESS'
```

## Falls die Firewall blockt

Port freigeben

```powershell
PS> New-NetFirewallRule `
  -DisplayName "SQL Server TCP 1433" `
  -Direction Inbound `
  -Protocol TCP `
  -LocalPort 1433 `
  -Action Allow
```

## Authentifizierung auf mixed mode stellen

Dies wird über den SQL Server Management Studio (SSMS) gemacht.

### Erste Verbindung mit SQL Server Express

```
Servername: localhost\SQLEXPRESS
Authentifizierung: Windows-Authentifizierung
Verschlüsselung: Obligatorisch (Mandatory)
Serverzertifikat vertrauen (nur lokale Testumgebung)
```

**Jetzt Verbinden.** 

Nach erfolgreicher Verbindung erscheint links der Objekt-Explorer mit den Datenbanken und weiteren Serverobjekten.

1. Rechtsklick auf den Server → Eigenschaften → Sicherheit
2. Serverauthentifizierung: SQL Server- und Windows-Authentifizierungsmodus

## sa user passwort setzen

Dies wird auch über den SQL Server Management Studio (SSMS) gemacht.

Zum Einstellen, auch wieder eine Verbindung mit dem   Windows-Administrator-Konto herstellen.

- Server → Sicherheit → Anmeldungen
- Rechtsklick auf sa
- Eigenschaften
- Unter Allgemein ein Passwort setzen.
- Unter Status:
  - Berechtigung zur Verbindung mit Datenbankmodul: Erteilen (Grant)
  - Anmeldename: Aktiviert (Enabled)


## Serverdienst Neu starten