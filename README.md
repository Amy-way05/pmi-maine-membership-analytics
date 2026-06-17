# PMI Maine Membership & Event Analytics

![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge&logo=r&logoColor=white)
![Analytics](https://img.shields.io/badge/Analytics-Portfolio_Project-0f766e?style=for-the-badge)
![Visualization](https://img.shields.io/badge/Visualization-ggplot2-f59e0b?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Public_Safe-success?style=for-the-badge)

An R-based analytics project exploring PMI Maine membership growth, event engagement, company participation, attendee behavior, and event fee patterns.

## Live Dashboard

View the executive case-study dashboard:

[https://amy-way05.github.io/pmi-maine-membership-analytics/](https://amy-way05.github.io/pmi-maine-membership-analytics/)

## Executive Snapshot

This project turns chapter membership and event registration data into decision-ready insights. The analysis looks at where membership is growing, which organizations are most represented, how members and guests engage with events, and which events attract the strongest participation.

The repository is built as a public portfolio project: clean structure, reproducible R code, anonymized sample data, visual outputs, and a presentation-ready deliverable.

## Business Questions

- How has membership enrollment changed over time?
- Which organizations have the strongest member representation?
- What is the mix of member vs guest event attendance?
- Which events generate the highest attendance?
- How do event fees vary across attendee types?
- What geographic participation patterns appear in attendance data?

## Key Visuals

### Membership Growth

![Membership growth over time](outputs/growth-membership.png)

### Company Representation

![Members by company](outputs/members-by-company.png)

### Member vs Guest Attendance

![Member vs guest attendance](outputs/member-vs-guest-attendance.png)

### Top Events

![Top events by attendance](outputs/top-events.png)

## Tools Used

- R
- tidyverse
- lubridate
- janitor
- ggplot2
- DT
- RStudio

## Repository Structure

```text
.
├── data/                    # Public-safe anonymized sample data
├── docs/                    # Project summary, methodology, and roadmap
├── outputs/                 # Exported charts and visual artifacts
├── presentation/            # Final presentation deliverable
├── scripts/                 # Utility scripts and repo health checks
├── src/                     # Reproducible R analysis code
├── README.md                # Project front door
└── Makefile                 # Local quality routines
```

## How To Run

Install the required R packages:

```r
install.packages(c("tidyverse", "lubridate", "janitor", "DT"))
```

Run the analysis from the repository root:

```r
source("src/pmi_maine_analysis.R")
```

Run the repository health check:

```bash
make doctor
```

## Data Privacy

The original project used membership and event registration exports. Because this repository is public, the included CSV files are anonymized samples. Member IDs, company names, and zip/postal codes have been replaced with consistent synthetic identifiers while preserving analytical structure.

## Deliverables

- Reproducible R analysis script: [src/pmi_maine_analysis.R](src/pmi_maine_analysis.R)
- Public-safe sample datasets: [data/sample_roster.csv](data/sample_roster.csv), [data/sample_events.csv](data/sample_events.csv)
- Visual outputs: [outputs/](outputs/)
- Final presentation: [presentation/pmi-maine-membership-analytics.pptx](presentation/pmi-maine-membership-analytics.pptx)
- Project methodology: [docs/methodology.md](docs/methodology.md)

## Portfolio Value

This project demonstrates practical analytics skills across data cleaning, joining datasets, exploratory analysis, visual storytelling, privacy-aware publishing, and business-facing communication.

## License

Released under the MIT License. See [LICENSE](LICENSE).
