
# RegEx Sheet

| Ausdruck | Bedeutung | Beispiel | Passende Zeichenkette |
|---|---|---|---|
| `^` | Anfang der Zeichenkette | `^Peter` | Peter Müller |
| `$` | Ende der Zeichenkette | `Meier$` | Anna Meier |
| `.` | Ein Beliebiges Zeichen außer Zeilenumbruch | `A.C` | ABC, A1C |
| `\d` | Eine Ziffer | `\d\d` | 42 |
| `\D` | Ein Zeichen, das keine Ziffer ist | `\D+` | ABC |
| `\w` | ASCII-Buchstabe, Ziffer oder Unterstrich | `\w+` | User_123 |
| `\W` | Kein Wortzeichen | `\W+` | !?% |
| `\s` | Whitespace-Zeichen | `A\sB` | A B |
| `\S` | Kein Whitespace-Zeichen | `\S+` | Hallo |
| `\b` | Wortgrenze | `\bSQL\b` | MS SQL Server |
| `\B` | Keine Wortgrenze | `\BSQL` | MySQL |
| `\t` | Tabulator | `A\tB` | A TAB B |
| `\n` | Zeilenumbruch | `\n` | Zeilenumbruch |
| `\r` | Wagenrücklauf | `\r` | Wagenrücklauf |
| `[ABC]` | Eines der angegebenen Zeichen | `[ABC]` | A, B oder C |
| `[^ABC]` | Keines der angegebenen Zeichen | `[^ABC]` | D, E oder F |
| `[A-Z]` | Großbuchstaben von A bis Z | `[A-Z]+` | HALLO |
| `[a-z]` | Kleinbuchstaben von a bis z | `[a-z]+` | hallo |
| `[0-9]` | Ziffer von 0 bis 9 | `[0-9]+` | 12345 |
| `[A-Za-z]` | Groß- oder Kleinbuchstaben | `[A-Za-z]+` | Hallo |
| `[A-Za-z0-9]` | Buchstaben oder Ziffern | `[A-Za-z0-9]+` | ABC123 |
| `[^0-9]` | Alle Zeichen außer Ziffern | `[^0-9]+` | Hallo |
| `*` | Null oder mehr Wiederholungen | `AB*C` | AC, ABC, ABBC |
| `+` | Eine oder mehr Wiederholungen | `AB+C` | ABC, ABBC |
| `?` | Null oder eine Wiederholung | `AB?C` | AC, ABC |
| `{n}` | Genau n Wiederholungen | `\d{5}` | 46535 |
| `{n,}` | Mindestens n Wiederholungen | `\d{3,}` | 123456 |
| `{n,m}` | Zwischen n und m Wiederholungen | `\d{2,4}` | 12, 123, 1234 |
| `*?` | Null oder mehr, möglichst wenige | `A.*?B` | Kürzeste passende Zeichenfolge |
| `+?` | Eine oder mehr, möglichst wenige | `A.+?B` | Kürzeste nicht leere Zeichenfolge zwischen A und B |
| `??` | Null oder eine, möglichst wenige | `AB??` | Bevorzugt A statt AB |
| `{n,m}?` | Zwischen n und m, möglichst wenige | `\d{2,5}?` | Bevorzugt zwei Ziffern |
| `\|` | Logisches ODER (Alternative) | `Hund\|Katze` | Hund oder Katze |
| `()` | Gruppierung mit Erfassung | `(ABC)+` | ABCABC |
| `(?:...)` | Gruppierung ohne Erfassung | `(?:ABC)+` | ABCABC |
| `(?i)` | Groß-/Kleinschreibung ignorieren | `(?i)sql` | SQL, sql, Sql |
| `(?m)` | Mehrzeilenmodus für ^ und $ | `(?m)^ABC` | ABC am Zeilenanfang |
| `(?s)` | Punkt erfasst auch Zeilenumbrüche | `(?s)A.*B` | A und B über mehrere Zeilen |
| `\A` | Absoluter Anfang des Textes | `\AABC` | ABC am Textanfang |
| `\z` | Absolutes Ende des Textes | `ABC\z` | ABC am Textende |
| `\p{L}` | Unicode-Buchstabe | `\p{L}+` | Müller |
| `\p{N}` | Unicode-Zahlenzeichen | `\p{N}+` | 123 |
| `\P{L}` | Kein Unicode-Buchstabe | `\P{L}+` | 123!? |
| `\.` | Tatsächlicher Punkt | `\.de$` | beispiel.de |
| `\+` | Tatsächliches Pluszeichen | `\+49` | +49 |
| `\*` | Tatsächliches Sternchen | `\*` | * |
| `\?` | Tatsächliches Fragezeichen | `\?` | ? |
| `\(` | Öffnende runde Klammer | `\(` | ( |
| `\)` | Schließende runde Klammer | `\)` | ) |
| `\[` | Öffnende eckige Klammer | `\[` | [ |
| `\]` | Schließende eckige Klammer | `\]` | ] |
| `\{` | Öffnende geschweifte Klammer | `\{` | { |
| `\}` | Schließende geschweifte Klammer | `\}` | } |
| `\\` | Tatsächlicher Backslash | `\\` | \ |