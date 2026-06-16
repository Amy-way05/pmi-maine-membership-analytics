# Architecture

This repository is organized as a compact analytics portfolio project. The goal is reproducibility, public-safe sharing, and business-facing storytelling.

## System Overview

```text
data/          Anonymized CSV samples used by the public analysis
src/           R analysis workflow
outputs/       Exported charts used in the README and presentation
presentation/  Final PowerPoint deliverable
docs/          Summary, methodology, and roadmap
scripts/       Repo health check and anonymization utility
```

## Data Flow

1. Source exports are anonymized with `scripts/anonymize_data.py`.
2. Public-safe CSVs are written to `data/`.
3. `src/pmi_maine_analysis.R` cleans, joins, summarizes, and visualizes the data.
4. Chart outputs are exported to `outputs/`.
5. The README and presentation use those outputs for stakeholder-facing storytelling.

## Design Principles

- Keep raw member-level exports out of the public repository.
- Make the published analysis reproducible from the repo root.
- Use readable file names that communicate business meaning.
- Separate source data, code, outputs, and presentation artifacts.
- Treat documentation as part of the deliverable.
