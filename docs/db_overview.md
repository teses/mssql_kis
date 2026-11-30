
# KIS - Krankenhausinformationssystems

# Module für ein KIS

- Personalverwaltung
  - Ärzte
  - Pflegepersonal
  - Abteilungen/Fachbereiche (Kardiologie)
- Patientenverwaltung
  - Stammdaten (Name, Geburtsdatum, Adresse)
  - Versicherungsdaten
- Stationsverwaltung
  - Stationen (z. B. Chirurgie Stationär, Chirurgie Überwachung, Kardiologie 1)
  - Zimmerbelegung
  - Pflegepersonal Einsatz in Stationen
- Aufnahme & Entlassung (ADT) (Admission, Discharge, Transfer)
  - Aufenthalte eines Patienten (Aufnahme, Entlassung)
  - Verlegung zwischen Stationen
- Behandlungsverwaltung
  - Arzttermine
  - Behandlungen mit Diagnosen
  - Behandlungsverlauf
  - Medikamentenverordnung mit Dosierung und Datum
  - Medikamente

# Beziehungen
- Personalverwaltung
  - Ein Arzt gehört zu einer Abteilung
  - Zu einer Abteilung gehören mehrere Ärzte
  - Ein Pflegepersonal arbeitet in einer Abteilung
  - In einer Abteilung arbeiten mehrere Pflegepersonal

- Patientenverwaltung
  - Ein Patient ist bei einer Versicherung versichert
  - Eine Versicherung hat mehrere Patienten

- Stationsverwaltung
  - Eine Abteilung hat mehrere Stationen
  - Eine Station hat mehrere Zimmer
  - Ein Patient liegt auf einen Zimmer
  - Ein Zimmer hat mehrere Patienten
  - Eine Station hat mehrere Pflegekräfte im Einsatz
  - Eine Pflegekraft kann Schichten auf verschiedene Stationen haben
 
- Aufnahme & Entlassung
  - Ein Patient kann mehrere Aufenthalte haben
  - Ein Aufenthalt gehört genau zu einen Patienten
  - Ein Aufenthalt ist auf einer Station
  - Eine Station hat mehrere Aufenthalte

- Behandlungsverwaltung
  - Ein Arzt hat mehrere Termine
  - Ein Termin wird von Einem Arzt durchgeführt
  - Ein Termin hat einen Patienten
  - Ein Patien kann mehrere Arzttermine haben
  - Eine Behandlung wird von einem Arzt gemacht
  - Ein Arzt hat mehrere Behandlungen
  - Eine Behandlung kann mehrere Diagnosen haben
  - Eine Diagnose kann bei mhereren Behandlungen vorkommen
  - Eine Behandlung hat mehrere Medikamentenverordnungen
  - Ein Medikament kann in mehreren VErordnungen enthalten sein
  - Eine Verordnung gehört zu einer Behandlung
