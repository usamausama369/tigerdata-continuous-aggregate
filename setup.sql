-- Tiger Cloud (TimescaleDB 2.32.2, PostgreSQL 18.7) — free shared service
-- MLH Global Hack Week: Open Source Week — "Accelerate Dashboards with Continuous Aggregates"

-- 1) Raw time-series table, converted to a hypertable
CREATE TABLE sensor_data (
  time        TIMESTAMPTZ NOT NULL,
  sensor_id   INT,
  temperature DOUBLE PRECISION
);
SELECT create_hypertable('sensor_data', 'time');

-- 2) Sample data: 3 sensors, one reading per minute for 7 days (30,243 rows)
INSERT INTO sensor_data
SELECT t, s, 20 + random() * 15
FROM generate_series(now() - interval '7 days', now(), interval '1 minute') t,
     generate_series(1, 3) s;
