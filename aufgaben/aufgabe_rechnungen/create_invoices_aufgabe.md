# Erweiterung der DB mit Rechnungsfunktion

Aufgabe: KrankenhausDB um Patientenrechnungen erweitern

Die KrankenhausDB soll um eine Rechnungsverwaltung ergänzt werden. Patienten erhalten Rechnungen über ihre Behandlungen. Jede Rechnung enthält einzelne Positionen und wird von einem Arzt ausgestellt. Der ausstellende Arzt kann ein anderer sein als der behandelnde Arzt.

## Beziehungen

- Ein Patient soll mehrere Rechnungen haben können
- Eine Rechnung gehört zu genau einen Patienten
- Eine Rechnung hat mehrere Positionen
- Eine Position gehört zu genau einer Rechnung
- Die Positionen sollen auch einer Behandlung zugeordnet werden können
  - Dies ist aber nicht zwingen Pflicht
- Eine Rechnung wird immer von einem Arzt geschrieben
- Ein Arzt kann mehrere Rechnungen für Patienten schreiben

Die vorhandene Tabelle Behandlungen enthält bereits den behandelnden Arzt. Über die neue Verknüpfung soll nachvollziehbar sein, welcher Arzt behandelt und welcher Arzt die Rechnung ausgestellt hat.

## Planung der Tabellen

Plane alle Tabellen und Spalten für die Datenbank

Folgende Regeln sollen gelten:

- Jede Rechnungsnummer ist eindeutig.
- Eine Positionsnummer darf innerhalb einer Rechnung nur einmal vorkommen.
- Die Menge muss größer als null sein.
- Der Einzelpreis darf nicht negativ sein und wird als DECIMAL gespeichert.
- Das Fälligkeitsdatum darf nicht vor dem Rechnungsdatum liegen.
- Erlaubte Statuswerte sind offen, bezahlt und storniert.

## Erstelle die passenden CREATE Anweisungen

Erstelle ein kommentiertes SQL-Skript für die Erweiterung. Wähle geeignete Datentypen und definiere Primärschlüssel, Fremdschlüssel

## Testdaten anlegen

Erstelle mindesten 6 Rechnungen für 4 Patienten

Berücksichtige dabei:

- Eine offene Rechnung mit bereits überschrittenem Fälligkeitsdatum.
- Eine bezahlte Rechnung.
- Eine Rechnung, deren ausstellender Arzt nicht der behandelnde Arzt ist.
- Alle Behandlungen einer Rechnung müssen zum Patienten dieser Rechnung gehören.

## SQL-Abfragen formulieren

Schreibe Abfragen für folgende Auswertungen:

1. Alle Rechnungen mit Rechnungsnummer, Patient, ausstellendem Arzt, Rechnungsdatum und Status.
2. Alle Positionen einer Rechnung mit Bezeichnung, Behandlungsdatum, behandelndem Arzt und Positionsbetrag.
3. Den Gesamtbetrag jeder Rechnung.
4. Alle offenen, überfälligen Rechnungen mit Patient und Gesamtbetrag.
5. Alle Rechnungspositionen, bei denen behandelnder und ausstellender Arzt unterschiedlich sind.