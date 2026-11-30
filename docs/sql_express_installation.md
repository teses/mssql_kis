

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
