




## Was sind Window Functions?

Window Functions ermöglichen Berechnungen über mehrere miteinander in Beziehung stehende Datensätze, ohne dabei die einzelnen Datensätze zu einer Ergebniszeile zusammenzufassen.

Typische Anwendungsfälle sind:
- Berechnung von Durchschnittswerten und Summen
- Vergleich eines Datensatzes mit seiner Gruppe
- Erstellung von Ranglisten
- Fortlaufende Nummerierung
- Berechnung kumulierter Summen
- Vergleich mit vorherigen oder nachfolgenden Datensätzen
- Berechnung gleitender Durchschnittswerte
Der entscheidende Unterschied zu GROUP BY: Die einzelnen Datensätze bleiben erhalten.

## Beispieldaten vorbereiten

```SQL
CREATE TABLE MitarbeiterDemo (
    MitarbeiterID INT PRIMARY KEY,
    Name VARCHAR(50),
    Abteilung VARCHAR(50),
    Gehalt DECIMAL(10,2)
);

INSERT INTO MitarbeiterDemo VALUES
(1, 'Anna',  'IT',       3000),
(2, 'Peter', 'IT',       4000),
(3, 'Lisa',  'IT',       5000),
(4, 'Tom',   'IT',       5000),
(5, 'Julia', 'Vertrieb', 2500),
(6, 'Max',   'Vertrieb', 3500),
(7, 'Laura', 'Vertrieb', 4500),
(8, 'Paul',  'Vertrieb', 5500);

SELECT * FROM MitarbeiterDemo;
```

## Der Unterschied zwischen GROUP BY und OVER()

Klassische Aggregatfunktion

Ermitteln Sie das durchschnittliche Gehalt jeder Abteilung.

```SQL
SELECT
    Abteilung,
    AVG(Gehalt) AS Durchschnitt
FROM MitarbeiterDemo
GROUP BY Abteilung;
```

Aggregatfunktion als Window Function

Jetzt verändern wir die Aufgabenstellung:

Zeigen Sie jeden Mitarbeiter mit seinem Gehalt und dem durchschnittlichen Gehalt seiner Abteilung an.

```SQL
SELECT
    *,
    AVG(Gehalt) OVER (
        PARTITION BY Abteilung
    ) AS Durchschnitt
FROM MitarbeiterDemo;
```

Mögliche Lösung mit Subselect

```SQL
SELECT 
	* ,
	(
		SELECT AVG(md.Gehalt) FROM MitarbeiterDemo AS md WHERE md.Abteilung = MitarbeiterDemo.Abteilung
	) AS Durchschnitt
FROM MitarbeiterDemo;
```

## Aufbau einer Window Function

Die allgemeine Syntax lässt sich vereinfacht folgendermaßen darstellen:

```SQL
FUNKTION() OVER (
    PARTITION BY Spalte
    ORDER BY Spalte
    ROWS ...
)
```

## Demos mit AVG,SUM,MIN,MAX,COUNT

Gesamte Tabelle – OVER()

```SQL
SELECT 
    *,
    AVG(Gehalt) OVER ()
    AS Ergebnis
FROM MitarbeiterDemo;

```

Nach Abteilung – PARTITION BY Abteilung

```SQL
SELECT 
    *,
    AVG(Gehalt) OVER (PARTITION BY Abteilung)
    AS Ergebnis
FROM MitarbeiterDemo;
```

`AVG()` kann mit `SUM()`, `MIN()`, `MAX()` ausgetauscht werden.

Bei `COUNT()` muss ein * rein

```SQL
SELECT 
    *,
    COUNT(*) OVER (PARTITION BY Abteilung)
    AS Ergebnis
FROM MitarbeiterDemo;
```

## Beispiel: Abweichung vom Durchschnitt berechnen

Aufgabenstellung: Wie viel verdient jeder Mitarbeiter mehr oder weniger als der Durchschnitt seiner Abteilung?

```SQL
SELECT
    *,
    AVG(Gehalt) OVER (
        PARTITION BY Abteilung
    ) AS Durchschnitt,
    Gehalt - AVG(Gehalt) OVER (
        PARTITION BY Abteilung
    ) AS Abweichung
FROM MitarbeiterDemo;
```

## Beispiel: ROW_NUMBER()

Die Funktion ROW_NUMBER() erzeugt eine fortlaufende Nummerierung.

```SQL
SELECT
    *,
    ROW_NUMBER() OVER (
        ORDER BY Gehalt DESC, MitarbeiterID
    ) AS Zeilennummer
FROM MitarbeiterDemo;
```

Mit PARTITION BY beginnt die Nummerierung innerhalb jeder Abteilung erneut.

```SQL
SELECT
    *,
    ROW_NUMBER() OVER (
        PARTITION BY Abteilung
        ORDER BY Gehalt DESC, MitarbeiterID
    ) AS Zeilennummer
FROM MitarbeiterDemo
ORDER BY Abteilung, Zeilennummer;
```

## Beispiel: ROW_NUMBER(), RANK() und DENSE_RANK()

Diese drei Funktionen lassen sich besonders gut gemeinsam demonstrieren.

```SQL
SELECT
    Name,
    Gehalt,
    ROW_NUMBER() OVER (
        ORDER BY Gehalt DESC, MitarbeiterID
    ) AS Zeilennummer,
    RANK() OVER (
        ORDER BY Gehalt DESC
    ) AS Rang,
    DENSE_RANK() OVER (
        ORDER BY Gehalt DESC
    ) AS DichterRang
FROM MitarbeiterDemo
WHERE Abteilung = 'IT'
ORDER BY Gehalt DESC, MitarbeiterID;
```

**Frage an die Teilnehmer**: Welche dieser Funktionen würden Sie bei einer sportlichen Rangliste verwenden und warum?

## Beispiel: Kumulierte Summe (Running Total)


Für dieses Beispiel erstellen wir eine weitere Tabelle mit täglichen Umsätzen.

```SQL
CREATE TABLE UmsatzDemo (
    Datum DATE PRIMARY KEY,
    Umsatz DECIMAL(10,2)
);

INSERT INTO UmsatzDemo VALUES
('2026-01-01', 100),
('2026-01-02', 200),
('2026-01-03', 150),
('2026-01-04', 300),
('2026-01-05', 250),
('2026-01-06', 400);
```

Aufgabenstellung: Wie hoch ist der bisher erzielte Gesamtumsatz an jedem Tag?

```SQL
SELECT
    Datum,
    Umsatz,
    SUM(Umsatz) OVER (
        ORDER BY Datum
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Gesamtumsatz
FROM UmsatzDemo
ORDER BY Datum;
```

### Tool

[Windows Function Tool](https://fachinformatiker-tools.de/window-functions.html)