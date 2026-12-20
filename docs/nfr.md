# Nicht-funktionale Anforderungen

Jede NFR muss **messbar** sein. Der Architekt leitet daraus Prüfungen in `scripts/check.d/` ab.

| ID | Kategorie | Anforderung | Messung / Nachweis |
|---|---|---|---|
| NFR-01 | Performance | 95 % der API-Antworten < 300 ms bei 50 gleichzeitigen Nutzern | Lasttest |
| NFR-02 | Sicherheit | Keine bekannten Schwachstellen mit Schweregrad hoch/kritisch in Abhängigkeiten | Dependency-Scan in CI |
| NFR-03 | Barrierefreiheit | WCAG 2.2 AA für alle Oberflächen | automatischer a11y-Test + Review |
| NFR-04 | Datenschutz | Personenbezogene Daten nur mit Zweck; Löschung auf Anfrage möglich | Review |
