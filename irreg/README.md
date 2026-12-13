# VTrain2k-IRREG

**Unregelmäßige Verben lernen** – Fortsetzung von VTrain2k für englische unregelmäßige Verben.

Die App lernt dir Infinitiv, Simple Past und Past Participle von unregelmäßigen englischen Verben. Dabei wird der **Infinitiv gezeigt** und die beiden anderen Formen abgefragt. Jede Zeile zählt als **2 Abfragen** (Simple Past + Past Participle).

Im Browser lokal lauffähig (kein Build, keine Installation, kein Backend) – ideal für offline-Vorbereitung und Wiederholung.

## Eingabeformat

Eine Zeile pro Verb:

```
Infinitiv, Simple Past, Past Participle | verb
go, went, gone | verb
take, took, taken | verb
eat, ate, eaten | verb
be, was, been | verb
```

- Drei Formen durch Komma getrennt (Infinitiv, Simple Past, Past Participle)
- Die Typ-Spalte `| verb` ist optional
- Zeilen, die mit `#` beginnen, werden ignoriert
- Alle geparsten Zeilen bekommen eine automatische Annahme `verb`, wenn die Typ-Spalte fehlt

## Features

- **Eingabemodus**: Infinitiv wird gezeigt – Simple Past und Past Participle werden in zwei Eingabefeldern abgefragt (1–3 Versuche möglich)
- **Karteikarten-Modus**: Infinitiv-Karte, aufdecken und beidseitig bewerten (Simple Past + Past Participle)
- **Listenhistorie** mit Rename/Löschen
- **Aufteilen der Hauptdatei** in Lerneinheiten (10 / 12 / 15 / 20 Abfragen pro Einheit, 2 Abfragen pro Verb), Einheiten werden niemals zwischen Verben getrennt
- **KI-Prompt** zum Übertragen von Verben aus Fotos (frei editierbar vor dem Kopieren)
- Statistik dieser Runde (Antwort- und Trefferquote, Lernzeit) + Fortschrittsdiagramm pro Liste über alle Durchläufe
- Offline-PWA (Service Worker, App-Menü mit Update-Suche)
- Speicherung ausschließlich im Browser (localStorage)

## Lokal testen

```bash
./start-server.sh
```

… dann `http://localhost:8080/` im Browser öffnen.

Alternative:
```bash
PORT=9000 ./start-server.sh      # anderer Port
HOST=0.0.0.0 ./start-server.sh    # von anderen Geräten im lokalen Netz erreichbar
```

Voraussetzung für Service Worker / Offline-Modus ist ein Webserver – ein direkter Doppelklick auf `index.html` reicht nicht.

## Projektstruktur

- `index.html` – die komplette App (HTML + CSS + JS)
- `manifest.json`, `sw.js`, `apple-touch-icon.png` – PWA-Dateien
- `start-server.sh` – lokaler Testserver
- `README.md`, `LICENSE`

## Verlinkung & Projektstruktur

VTrain2k-IRREG liegt als Unterordner `irreg/` im **Haupt-Repository** [maekdev/VTrain2k](https://github.com/maekdev/VTrain2k).

- In der Haupt-App öffnet das Hidden-Menü (Versions-Button oben rechts) die Variante direkt im neuen Tab
- Live unter `https://maekdev.github.io/VTrain2k/irreg/`
- Der Quellcode liegt unter `maekdev/VTrain2k/tree/main/irreg`

## Lizenz

Gleiche Lizenz wie VTrain2k (siehe `LICENSE`).
