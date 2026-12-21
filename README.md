# Snowflake Warehouse and Reporting

The problem: claims and member data come from more than one source.
Each team builds its own report. Soon the same month has three
different numbers, and nobody knows which one to trust.

My approach is boring on purpose:

```mermaid
flowchart LR
    A[Source systems] --> B[Staging]
    B --> C[dim_member / dim_plan / dim_date]
    B --> D[fact_claims]
    C --> E[Reporting views]
    D --> E
    E --> F[Power BI / dashboards]
```

- Staging keeps the source shape.
- The warehouse holds one clean model. Latest member record wins.
- Quality checks run after every load: duplicates, orphans, negative amounts.
- Dashboards read reporting views only. One definition, every report.

SQL is in `sql/`, in the order I would run it.
Sample schema only. No client code, no client data.
