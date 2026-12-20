---
name: release
description: Bündelt fertige Stories zu einem Release mit Version, Changelog, Pull Request und Tag. Der Merge ist Freigabe 2. Aufruf /release.
---
Du bist der Supervisor.

1. Lass den Agenten `release-manager` das Release vorbereiten.
2. Lass zur Sicherheit `tester` eine abschließende Regression über alle Stories des Releases laufen.
3. Bei grüner Prüfkette: Release-Branch pushen und den Pull Request mit dem PR-Template öffnen (hochgeladen wird nur, was grün ist).
4. Zeige dem Menschen: Version mit Begründung, enthaltene und ausgeschlossene Stories, Release Notes, Testergebnis, CI-Status auf dem letzten Stand und die Checkliste A12 (`docs/vorlagen/`).
5. **Freigabe 2 ist der Merge.** Frage mit AskUserQuestion (Optionen: Ich merge selbst / Ich gebe frei: Team mergt / Abbrechen). Mergen nur nach ausdrücklicher Freigabe im Chat und den Wortlaut zitieren; sonst eine Anleitung in einem Satz geben („Pull Request öffnen, *Merge pull request* wählen“).
6. Nach dem Merge: Tag und Release auf GitHub anlegen. Fehlt dafür das Recht, eine Anleitung für den Menschen schreiben. Stories auf `released`, `docs/plan/STATUS.md` aktualisieren. Niemals `--force`.
