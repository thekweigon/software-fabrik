# Qualitätsziele (ISO/IEC 25010)

Die **Top-3** steuern Architekturentscheidungen; Schwellen werden in CI geprüft.

| Rang | Qualitätsmerkmal | Ziel | Schwelle / Gate |
|---|---|---|---|
| 1 | Funktionale Eignung | Alle Akzeptanzkriterien automatisiert getestet | `trace.sh`: 0 Stories ohne Test |
| 2 | Wartbarkeit | Verständlicher, modularer Code | Testabdeckung ≥ 80 %, Linter ohne Fehler |
| 3 | Sicherheit | Keine bekannten Schwachstellen | Dependency-Scan ohne hoch/kritisch |
| – | Benutzbarkeit | | |
| – | Zuverlässigkeit | | |
| – | Effizienz | | |
| – | Übertragbarkeit | | |
