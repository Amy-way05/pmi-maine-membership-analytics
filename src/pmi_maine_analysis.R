library(tidyverse)
library(lubridate)
library(janitor)
library(DT)

theme_set(theme_minimal(base_size = 12))

dir.create("outputs", showWarnings = FALSE)

roster <- read_csv("data/sample_roster.csv", show_col_types = FALSE) |>
  clean_names() |>
  mutate(
    date_joined = mdy(date_joined),
    date_paid_through = mdy(date_paid_through)
  ) |>
  select(-alternate_zip_postal_code)

events <- read_csv("data/sample_events.csv", show_col_types = FALSE) |>
  clean_names() |>
  select(-net_due, -cash, -check) |>
  mutate(
    across(where(is.character), ~ replace_na(.x, "Unknown")),
    across(where(is.numeric), ~ replace_na(.x, 0)),
    order_date = as.Date(order_date, format = "%m/%d/%Y %H:%M"),
    month_year = format(order_date, "%Y-%m")
  )

member_count <- roster |>
  mutate(joining_year = year(date_joined)) |>
  filter(!is.na(joining_year)) |>
  count(joining_year, name = "members_joined")

company_summary <- roster |>
  filter(!is.na(company_name), company_name != "Unknown") |>
  count(company_name, sort = TRUE, name = "member_count") |>
  slice_head(n = 15)

attendance_counts <- events |>
  count(type, name = "total_attendees")

event_summary <- events |>
  count(meeting_name, sort = TRUE, name = "total_attendees")

top_events <- event_summary |>
  slice_head(n = 2)

combined_data <- events |>
  left_join(roster, by = "member_id")

zip_summary <- combined_data |>
  filter(!is.na(zip_postal_code), zip_postal_code != "Unknown") |>
  count(zip_postal_code, sort = TRUE, name = "total_attendees") |>
  slice_head(n = 15)

members_joined_plot <- ggplot(member_count, aes(joining_year, members_joined)) +
  geom_col(fill = "#16a34a") +
  labs(
    title = "Number of Members Joined per Year",
    x = "Year Joined",
    y = "Members Joined"
  )

ggsave("outputs/members-joined-per-year.png", members_joined_plot, width = 8, height = 5)

growth_plot <- ggplot(member_count, aes(joining_year, members_joined)) +
  geom_line(color = "#2563eb", linewidth = 1) +
  geom_point(color = "#dc2626", size = 3) +
  labs(
    title = "Growth of Membership Enrollment Over Time",
    x = "Year",
    y = "Members Enrolled"
  )

ggsave("outputs/growth-membership.png", growth_plot, width = 8, height = 5)

company_plot <- ggplot(company_summary, aes(reorder(company_name, member_count), member_count)) +
  geom_col(fill = "#db2777") +
  coord_flip() +
  labs(
    title = "Top Companies by Member Representation",
    x = "Company",
    y = "Members"
  )

ggsave("outputs/members-by-company.png", company_plot, width = 8, height = 5)

attendance_plot <- ggplot(attendance_counts, aes("", total_attendees, fill = type)) +
  geom_col(width = 1) +
  coord_polar("y", start = 0) +
  labs(
    title = "Member vs Guest Attendance",
    x = NULL,
    y = NULL,
    fill = "Attendee Type"
  )

ggsave("outputs/member-vs-guest-attendance.png", attendance_plot, width = 7, height = 5)

fee_plot <- ggplot(events, aes(type, total_fee)) +
  geom_boxplot(fill = "#facc15") +
  labs(
    title = "Event Cost Distribution by Attendee Type",
    x = "Attendee Type",
    y = "Total Fee"
  )

ggsave("outputs/event-cost-distribution.png", fee_plot, width = 8, height = 5)

event_plot <- ggplot(event_summary, aes(reorder(meeting_name, total_attendees), total_attendees)) +
  geom_col(fill = "#f97316") +
  coord_flip() +
  labs(
    title = "Total Event Attendance by Meeting Name",
    x = "Event",
    y = "Attendees"
  )

ggsave("outputs/meeting-attendance.png", event_plot, width = 12, height = 6)

top_event_plot <- ggplot(top_events, aes(reorder(meeting_name, total_attendees), total_attendees)) +
  geom_col(fill = "#fb7185") +
  coord_flip() +
  labs(
    title = "Top Events by Attendance",
    x = "Event",
    y = "Attendees"
  )

ggsave("outputs/top-events.png", top_event_plot, width = 12, height = 5)

zip_plot <- ggplot(zip_summary, aes(reorder(zip_postal_code, total_attendees), total_attendees)) +
  geom_col(fill = "#8b5cf6") +
  coord_flip() +
  labs(
    title = "Total Attendees by Zip Code Group",
    x = "Zip Code Group",
    y = "Attendees"
  )

ggsave("outputs/attendees-by-zip.png", zip_plot, width = 12, height = 6)

datatable(event_summary, options = list(pageLength = 10, autoWidth = TRUE))
