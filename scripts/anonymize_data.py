#!/usr/bin/env python3
"""Create portfolio-safe sample data from the original PMI Maine exports."""

from __future__ import annotations

import csv
from pathlib import Path


SOURCE_DIR = Path("/Volumes/One Touch/NEU R ASSIGN/R Projects/PMI - maine")
OUTPUT_DIR = Path("data")


def value_is_present(value: str | None) -> bool:
  return value is not None and value.strip() not in {"", "NA", "N/A", "Unknown"}


def token_for(mapping: dict[str, str], raw_value: str, prefix: str) -> str:
  if raw_value not in mapping:
    mapping[raw_value] = f"{prefix}_{len(mapping) + 1:04d}"
  return mapping[raw_value]


def anonymize() -> None:
  OUTPUT_DIR.mkdir(exist_ok=True)

  member_map: dict[str, str] = {}
  company_map: dict[str, str] = {}
  zip_map: dict[str, str] = {}

  roster_source = SOURCE_DIR / "roster.csv"
  events_source = SOURCE_DIR / "events.csv"

  with roster_source.open(newline="", encoding="utf-8-sig") as source_file:
    rows = list(csv.DictReader(source_file))

  roster_output = OUTPUT_DIR / "sample_roster.csv"
  with roster_output.open("w", newline="", encoding="utf-8") as output_file:
    writer = csv.DictWriter(output_file, fieldnames=rows[0].keys())
    writer.writeheader()
    for row in rows:
      if value_is_present(row.get("member_id")):
        row["member_id"] = token_for(member_map, row["member_id"], "member")
      if value_is_present(row.get("company_name")):
        row["company_name"] = token_for(company_map, row["company_name"], "company")
      if value_is_present(row.get("zip_postal_code")):
        row["zip_postal_code"] = token_for(zip_map, row["zip_postal_code"], "zip")
      if value_is_present(row.get("alternate_zip_postal_code")):
        row["alternate_zip_postal_code"] = token_for(zip_map, row["alternate_zip_postal_code"], "zip")
      writer.writerow(row)

  with events_source.open(newline="", encoding="utf-8-sig") as source_file:
    rows = list(csv.DictReader(source_file))

  events_output = OUTPUT_DIR / "sample_events.csv"
  with events_output.open("w", newline="", encoding="utf-8") as output_file:
    writer = csv.DictWriter(output_file, fieldnames=rows[0].keys())
    writer.writeheader()
    for row in rows:
      if value_is_present(row.get("member_id")):
        row["member_id"] = token_for(member_map, row["member_id"], "member")
      if value_is_present(row.get("company")):
        row["company"] = token_for(company_map, row["company"], "company")
      writer.writerow(row)


if __name__ == "__main__":
  anonymize()
