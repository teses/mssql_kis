# Aufgaben zu Stored Procedures

Erstelle für jede Aufgabe eine Stored Procedure für die Datenbank `KrankenhausDB`.

## 1. Patienten suchen

Suche Patienten anhand eines übergebenen Suchbegriffs.

Der Suchbegriff soll sowohl im **Vornamen** als auch im **Nachnamen** gesucht werden. Auch Teile eines Namens sollen gefunden werden.

## 2. Einen Patientenaufenthalt eintragen

Trage für einen vorhandenen Patienten einen neuen Aufenthalt auf einer Station ein. Ordne dem Patienten dabei das angegebene Zimmer zu.

Die Stored Procedure soll folgende Parameter erhalten:

- `Vorname`
- `Nachname`
- `Geburtsdatum`
- `AufnahmeDatum`
- `StationName`
- `Zimmernr`

Der Status des neuen Aufenthalts soll automatisch auf `aktiv` gesetzt werden.

## 3. Pflegepersonal eintragen

Trage eine neue Pflegekraft mit **Vorname**, **Nachname** und dem **Namen ihrer Abteilung** ein.

Die zugehörige Abteilungs-ID soll anhand des übergebenen Abteilungsnamens ermittelt werden.

## 4. Rechnungen suchen

Suche Rechnungen anhand eines übergebenen Suchbegriffs.

Gesucht werden soll:

- im Kundennamen, also im Vor- und Nachnamen des Patienten,
- in der Rechnungsnummer.

Auch Teilbegriffe sollen gefunden werden.

## 5. Rechnungspositionen anzeigen

Zeige alle Positionen einer Rechnung anhand ihrer **Rechnungsnummer** an.

## 6. Rechnungen eines Arztes auflisten

Liste alle Rechnungen auf, die ein bestimmter Arzt ausgestellt hat.

Die Auswahl soll anhand des **Arztnamens** erfolgen.
