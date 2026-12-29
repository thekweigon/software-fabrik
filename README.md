# Software-Fabrik

> **English:** This is the template `software-fabrik` from the book *Your AI Software Factory* by Klaus Weigand (chapter 7, checklist A5). Its files are in German, but you can still use it: create your project with “Use this template” and ask the team in your first message to speak English with you. The finished example from the book, the Material Compass, is documented in English: [README.en.md](https://github.com/thekweigon/werkstoffkompass/blob/main/README.en.md). This template is the version that goes with the book and is no longer developed.

Vorlage für Projekte, die ein KI-Team aus Claude-Code-Agenten aus **User Stories, Features, NFRs und Qualitätszielen** umsetzt: planen, entwickeln, testen, dokumentieren, releasen.

## Zum Buch

Diese Vorlage gehört zum Buch „Deine KI Software Fabrik“ von Klaus Weigand. Sie ist die leere Fabrik, aus der du dein eigenes Projekt anlegst. Ein fertiges Beispiel, das daraus entstanden ist, findest du im Repository [Werkstoffkompass](https://github.com/thekweigon/werkstoffkompass) (abgeschlossen und archiviert).

> **Stand zum Buch:** Diese Vorlage wird nicht weiterentwickelt. Du kannst sie weiter nutzen, kopieren und für dein Projekt anpassen.

## Schnellstart

In vier Schritten zur eigenen Fabrik (ausführlich in Kapitel 7 des Buchs, Checkliste A5 in `docs/vorlagen/`):

1. **Prüf, ob die Vorlage aktuell ist.** Den aktuellen Stand findest du hier: Es ist der Stand zum Buch, neuere Fassungen folgen nicht. Pflegst du eine eigene Kopie, übernimm dort zuerst neue Erfahrungen.
2. **Leg aus der Vorlage dein Projekt an.** Auf GitHub „Use this template“ → „Create a new repository“, kurzer Name, Sichtbarkeit **privat**. „Include all branches“ lässt du aus: Du brauchst nur den Hauptstand.
3. **Starte eine Sitzung mit Claude Code** für dein neues Projekt (claude.ai/code oder die Claude-App). Erscheint das Projekt nicht in der Auswahl, gib es der Claude-App auf GitHub zusätzlich frei.
4. **Stell dich dem Team vor:** wer du bist, Sprache, Anrede, deine Rolle als Product Owner, das Vorhaben in einem Satz. Danach: „Halte Sprache und Anrede in der CLAUDE.md fest.“

Danach geht es mit der Vision weiter (`docs/vision.md`, `docs/nfr.md`, `docs/quality-goals.md`). Leg vorher in `docs/aufstellung.md` fest, wie dein KI-Team arbeitet. Im Alltag reichen drei Befehle: `/story <Briefing>`, `/deliver US-001`, `/release`.

Du gibst an zwei Stellen frei: **Architektur und Plan** (Freigabe 1) und **Release** (Freigabe 2, der Merge des Release-Pull-Requests). Den Merge machst du selbst oder gibst ihn im Chat ausdrücklich frei. Alles dazwischen läuft automatisch.

## Als Product Owner arbeiten

Wie du Briefings schreibst, Rückfragen beantwortest, Freigaben prüfst und Releases schneidest, steht im [Playbook für Product Owner](docs/playbook-product-owner.md). Vorlagen und Checklisten A1–A15 liegen in [`docs/vorlagen/`](docs/vorlagen/README.md).

## Vor dem Start

- [ ] Git-Identität gesetzt (`git config --global user.name` / `user.email`, gern die GitHub-noreply-Adresse).
- [ ] Lizenz des Projekts entschieden (`LICENSE`, siehe „Lizenz“ unten), Rechte an Referenz- und Testdaten geklärt.
- [ ] Sprachen festgelegt: nur Deutsch oder mehrsprachig? Mehrsprachigkeit früh per ADR entscheiden.
- [ ] Secrets nur in `.env`; Beispielwerte in `.env.example`.
- [ ] Fachliche Baseline und Testdaten benannt (was muss das Produkt mindestens erreichen?).
- [ ] Aufstellung festgelegt (docs/aufstellung.md): ein Chat oder mehrere Teams, Supervision, Berichtswege, Vertraulichkeit.

## Das Team (`.claude/agents/`)

| Agent | Rolle |
|---|---|
| (Hauptsitzung) | **Supervisor** – plant, delegiert, prüft Gates, holt Freigaben |
| `requirements-analyst` | prüft Stories, NFRs, Qualitätsziele auf Lücken |
| `architect` | Technologie, arc42, ADRs, Prüfkette (`scripts/check.d`) |
| `backend-dev` / `frontend-dev` / `fullstack-dev` | Umsetzung |
| `data-analyst` | Datenmodell, Auswertungen, Datenqualität |
| `tester` | Tests aus Akzeptanzkriterien, unabhängig von der Entwicklung |
| `reviewer` | Code-, Sicherheits- und NFR-Review (nur lesend) |
| `tech-writer` | Bedienungsanleitung, Entwickler-Doku |
| `release-manager` | Version, Changelog, Pull Request, Tag |

## Qualitätssicherung

- `scripts/check.sh` führt alle Prüfungen aus `scripts/check.d/` aus (legt der Architekt je Stack an). Einzelne Stufen: `scripts/check.sh 10 30`, Übersicht: `scripts/check.sh --list`.
- Agenten arbeiten parallel in Git-Worktrees; `scripts/worktree-setup.sh` verlinkt dort installierte Abhängigkeiten aus dem Haupt-Checkout.
- Hook nach jeder Dateiänderung: Formatierung. Hook vor Abschluss: `check.sh` muss grün sein.
- CI (`.github/workflows/ci.yml`) führt dieselbe Prüfkette bei jedem Pull Request aus.
- `scripts/trace.sh`: Welche Story hat Tests, welche nicht?

## Hinweise zur Prüfkette

- **Leere Prüfkette:** Solange `scripts/check.d/` leer ist, ist die CI grün, ohne etwas zu prüfen. Die Prüfungen legt der Architekt beim ersten `/deliver` für deinen Stack an. Bis dahin heißt „grün“ nur: Es gibt noch nichts zu prüfen.
- **Branch-Schutz:** Regeln, die den Merge ohne grüne CI auf GitHub technisch sperren, gibt es für private Repositories nur in bezahlten GitHub-Tarifen. Im kostenlosen Tarif schützt dich die Regel in der `CLAUDE.md`: Hochgeladen und gemergt wird nur, was grün ist.

## Betrieb ohne Cloud-KI

Grenzen und Empfehlungen für den Betrieb mit einem lokalen Modell stehen in `docs/architecture/tech-radar.md` → „Lokaler Betrieb“. Die Einrichtung hängt vom eigenen Rechner ab und ist nicht Teil dieser Vorlage.

## Lizenz

Diese Vorlage steht unter der [MIT-Lizenz](LICENSE). Ein Projekt, das du mit „Use this template“ anlegst, übernimmt die Datei `LICENSE` unverändert. Für dein Projekt kannst du sie anpassen: deinen Namen in die Copyright-Zeile schreiben, eine andere Lizenz wählen oder sie bei einem internen Projekt durch einen Hinweis auf eure Rechte ersetzen. Entscheide das vor dem ersten Release (Checkliste „Vor dem Start“).
