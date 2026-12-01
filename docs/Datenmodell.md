# Tabellen und Spaltennamen

## Stamdaten
### Patienten
- PatientID
- VersicherungID
- ZimmerNr
- Vorname
- Nachname 
- Geburtsdatum

### Ärzte
- ArztID
- AbteilungID
- Vorname
- Nachname

### Pflegepersonal
- PersonalID
- AbteilungID
- Vorname
- Nachname
- Qualifikation

### Abteilungen/Fachbereiche
- AbteilungID
- Name
 
### Versicherungen
- VersicherungID
- Name

## Aufenthalt- & Stationsmanagement

### Stationen
- StationID
- AbteilungID
- Name
- Beschreibung

### Zimmer
- ZimmerID
- StationID
- ZimmerNr
- Etage
- Zimmertyp (Einzelzimmer, Zweibettzimmer usw.)

### Aufenthalte
- AufenthaltID
- PatientID
- StationID
- AufnahmeDatum
- EntlassungsDatum
- Status (aktiv, abgeschlossen)

### Stationseinsatz
- EinsatzID
- PflegekraftID
- StationID
- Datum
- Schicht (Frühdienst, Spätdienst, Nachtdienst)

## Behandlungsmanagement

### Termine
- TerminID
- PatientID
- ArztID
- TerminDatum
- Status (geplant, durchgeführt, abgesagt)

### Behandlungen
- BehandlungID
- PatientID
- ArztID
- Beschreibung
- Datum

### Medikamente
- MedikamentID
- Name
- Beschreibung
- PZN

### Medikamentenverordnungen
- VerordnungID
- BehandlungID
- MedikamentID
- Dosierung
- StartDatum
- EndDatum

### Diagnosen
- DiagnoseID
- Bezeichnung
- ICDCode

### Behandlungsdiagnosen
- BehandlungID
- DiagnoseID
