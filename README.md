# Tiger Data — Continuous Aggregate Dashboard Demo

Submission for **MLH Global Hack Week: Open Source Week (Dec 4–10, 2026)** — challenge *"Accelerate Dashboards with Continuous Aggregates"*.

## What I built
On a free **Tiger Cloud** service (TimescaleDB 2.32.2 on PostgreSQL 18.7, AWS us-east-1):

1. **Hypertable** `sensor_data` — time-series table partitioned on `time`.
2. **Sample data** — 3 sensors, one reading per minute for 7 days → **30,243 rows**.
3. **Continuous aggregate** `sensor_hourly` — `time_bucket('1 hour')` with `AVG`, `MIN`, `MAX`, `COUNT` per sensor.
4. **Refresh policy** — refreshes every 30 minutes (policy job id **1001**), so dashboards always read fresh pre-computed rows.

## Why it matters
A dashboard showing hourly metrics would normally scan every raw row. The continuous aggregate pre-computes those hourly buckets in the background, so the dashboard query reads ~3 rows per hour instead of ~180 raw readings — much faster and much lighter on the database.

## Files
| File | Purpose |
|---|---|
| `setup.sql` | Creates the hypertable and loads sample data |
| `continuous_aggregate.sql` | Creates the CAGG and its refresh policy |
| `query.sql` | Dashboard query on the hourly aggregate |

## Result (query on `sensor_hourly`, times in UTC)
| hr | sensor | avg °C | min °C | max °C |
|---|---|---|---|---|
| 12-04 20:00 | 3 | 28.1 | 20.4 | 34.9 |
| 12-04 20:00 | 1 | 27.0 | 20.5 | 34.6 |
| 12-04 20:00 | 2 | 27.6 | 20.2 | 34.8 |
| 12-04 19:00 | 2 | 27.1 | 20.1 | 34.9 |
| 12-04 19:00 | 3 | 27.5 | 20.3 | 35.0 |
| 12-04 19:00 | 1 | 27.7 | 20.0 | 35.0 |
| 12-04 18:00 | 1 | 28.7 | 20.2 | 35.0 |
| 12-04 18:00 | 3 | 27.0 | 20.3 | 34.9 |
| 12-04 18:00 | 2 | 28.0 | 20.1 | 35.0 |
| 12-04 17:00 | 1 | 27.1 | 20.3 | 34.5 |
| 12-04 17:00 | 3 | 27.4 | 20.2 | 34.9 |
| 12-04 17:00 | 2 | 27.7 | 20.0 | 35.0 |

Temperatures are randomly generated sample data (20–35 °C), not real sensor readings.

## Run it yourself
Create a free service at [Tiger Cloud](https://console.cloud.tigerdata.com), open the SQL Editor, and run `setup.sql`, then `continuous_aggregate.sql`, then `query.sql`.

Built by [@usamausama369](https://github.com/usamausama369).
