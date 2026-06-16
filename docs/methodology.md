# Methodology

## Data Sources

The project uses two CSV-style inputs:

- Membership roster export.
- Event registration export.

For public sharing, the repository includes anonymized sample files instead of raw member-level data.

## Cleaning Steps

- Standardized column names with `janitor::clean_names()`.
- Parsed membership and event date fields.
- Removed unused payment columns from the event dataset.
- Replaced missing character values with `Unknown`.
- Replaced missing numeric values with `0`.
- Joined event and roster data by anonymized `member_id`.

## Analysis Steps

- Counted yearly membership joins.
- Ranked organizations by member representation.
- Compared member and guest attendance totals.
- Summarized attendance by meeting name.
- Identified the highest-attendance events.
- Visualized event fee distribution by attendee type.
- Summarized attendance by anonymized zip code group.

## Privacy Approach

The anonymization script replaces sensitive identifiers with stable synthetic labels:

- `member_id` becomes `member_0001`, `member_0002`, and so on.
- Company names become `company_0001`, `company_0002`, and so on.
- Zip/postal codes become `zip_0001`, `zip_0002`, and so on.

This preserves the analytical relationships while preventing public exposure of raw member-level details.
