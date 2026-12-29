# Changelog

Format nach [Keep a Changelog](https://keepachangelog.com/de/1.1.0/), Versionierung nach [SemVer](https://semver.org/lang/de/).

## [Unreleased]

### Hinzugefügt
- `LICENSE` (MIT); README erklärt, dass neue Projekte die Lizenz übernehmen und anpassen können.
- `docs/vorlagen/`: Vorlagen und Checklisten A1–A15 aus dem Buch.
- `docs/plan/STATUS.md` (Statusübersicht nach A9) und `.env.example`.
- CLAUDE.md: Regel „Hochgeladen wird nur, was grün ist“; Story-Status von `entwurf` bis `released`.
- README: Hinweise zur leeren Prüfkette und zum Branch-Schutz in privaten Repositories.
- Fragenblock „Aufstellung“ (`docs/aufstellung.md`): ein Chat oder mehrere Teams, Supervision, Berichtswege, Vertraulichkeit, Erklärtiefe; verlinkt aus README und Playbook.
- Playbook für Product Owner (`docs/playbook-product-owner.md`): Briefings, Rückfragen, Freigaben, Release-Schnitt, Abnahme, Stolperfallen.
- `scripts/worktree-setup.sh`: verlinkt `node_modules` und `.venv` in Agenten-Worktrees.
- `scripts/check.sh`: Stufenauswahl (`scripts/check.sh 10 30`), `--list`, Laufzeit je Stufe.
- README: Checkliste „Vor dem Start“ (Git-Identität, Lizenz, Datenrechte, Sprachen).
- CLAUDE.md: Regeln für Parallelarbeit im Team, Testregeln, KI und ML im Produkt, Briefings.

### Geändert
- Freigabe 2 ist der Merge des Release-Pull-Requests: selbst mergen oder im Chat ausdrücklich freigeben (CLAUDE.md, Playbook, `release-manager`, `/release`).
- README-Schnellstart: vier Schritte wie im Buch, Ansprache mit „du“.
- `/deliver` Phase 3: Pflichtinhalt jedes Worktree-Auftrags, Zusammenführen per Cherry-Pick, abschließender Gesamtlauf ohne Parallellast.
- `architect`: schnelle, stufenweise Prüfkette; Selbstprüfung des Plans (ein Schreiber je Datei, generierte Dateien, Teilung ab Größe L); Mehrsprachigkeit früh entscheiden.
- `requirements-analyst`: Teilungsvorschlag für große Stories, Entscheidungen mit Datum in der Story.
- Entwickler-Agenten: Worktree-Regeln.

### Behoben
- `scripts/trace.sh`: Ein Test für AK-10 zählt nicht mehr als Test für AK-1.

### Entfernt
- Persönliche Hilfsskripte `bin/backup-developer`, `bin/restore-developer`, `bin/claude-local`, `bin/new-project`.
- Playbook „Lokaler Betrieb“ (`docs/playbook/Playbook-Lokaler-Betrieb.docx`): beschrieb eine persönliche Einrichtung.
