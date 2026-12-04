-- 3) Continuous aggregate: hourly avg / min / max / count per sensor
CREATE MATERIALIZED VIEW sensor_hourly
WITH (timescaledb.continuous) AS
SELECT time_bucket('1 hour', time) AS bucket,
       sensor_id,
       AVG(temperature) AS avg_temp,
       MIN(temperature) AS min_temp,
       MAX(temperature) AS max_temp,
       COUNT(*)         AS readings
FROM sensor_data
GROUP BY bucket, sensor_id;

-- 4) Refresh policy: keep the aggregate up to date every 30 minutes (job id 1001)
SELECT add_continuous_aggregate_policy('sensor_hourly',
  start_offset      => INTERVAL '7 days',
  end_offset        => INTERVAL '1 hour',
  schedule_interval => INTERVAL '30 minutes');
