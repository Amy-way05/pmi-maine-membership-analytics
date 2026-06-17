# PMI Maine Membership & Event Analytics

<p>
  <img src="assets/badges/r.svg" alt="R Analysis">
  <img src="assets/badges/analytics.svg" alt="Analytics Portfolio">
  <img src="assets/badges/visualization.svg" alt="ggplot2 Visuals">
  <img src="assets/badges/public-safe.svg" alt="Public Safe">
</p>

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

<table>
  <tr>
    <td width="50%">
      <strong>Membership Growth</strong><br>
      <img src="outputs/growth-membership.png" alt="Membership growth over time" width="100%">
    </td>
    <td width="50%">
      <strong>Company Representation</strong><br>
      <img src="outputs/members-by-company.png" alt="Members by company" width="100%">
    </td>
  </tr>
  <tr>
    <td width="50%">
      <strong>Member vs Guest Attendance</strong><br>
      <img src="outputs/member-vs-guest-attendance.png" alt="Member versus guest attendance" width="100%">
    </td>
    <td width="50%">
      <strong>Top Events by Attendance</strong><br>
      <img src="outputs/top-events.png" alt="Top events by attendance" width="100%">
    </td>
  </tr>
</table>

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
