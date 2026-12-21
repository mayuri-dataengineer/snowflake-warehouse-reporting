# Architecture notes

- Staging keeps source shape; warehouse holds the trusted model.
- Dashboards read `reporting` views only — one definition, every report.
- Quality SQL runs after every load; a failed check stops publishing.
