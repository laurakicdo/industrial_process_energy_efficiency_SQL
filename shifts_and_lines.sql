SELECT
  shift,
  production_line,
  COUNT(*) AS record_count,
  ROUND(AVG(energy_per_unit), 3) AS avg_energy_per_unit,
  ROUND(AVG(power_consumption), 2) AS avg_power_consumption,
  ROUND(AVG(production_volume), 2) AS avg_production_volume,
  ROUND(AVG(downtime_minutes), 2) AS avg_downtime_minutes,
  ROUND(AVG(production_efficiency), 2) AS avg_production_efficiency
FROM
  `process-energy-efficiency.production_operations_data.energy_data`
GROUP BY
  shift,
  production_line
ORDER BY
  avg_energy_per_unit ASC;