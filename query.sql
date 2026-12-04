-- 5) Dashboard query: reads pre-computed hourly rows instead of scanning raw data
SELECT to_char(bucket, 'MM-DD HH24:00') AS hr,
       sensor_id                        AS s,
       round(avg_temp::numeric, 1)      AS avg,
       round(min_temp::numeric, 1)      AS min,
       round(max_temp::numeric, 1)      AS max
FROM sensor_hourly
ORDER BY bucket DESC
LIMIT 12;
