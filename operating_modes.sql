SELECT
  operation_mode,
  COUNT(*) AS record_count,
  ROUND(AVG(energy_per_unit), 3) AS avg_energy_per_unit,
  ROUND(MIN(energy_per_unit), 3) AS min_energy_per_unit,
  ROUND(MAX(energy_per_unit), 3) AS max_energy_per_unit,
  ROUND(AVG(power_consumption), 2) AS avg_power_consumption,
  ROUND(AVG(production_volume), 2) AS avg_production_volume,
  ROUND(AVG(production_efficiency), 2) AS avg_production_efficiency
FROM
  `process-energy-efficiency.production_operations_data.energy_data`
GROUP BY
  operation_mode
ORDER BY
  avg_energy_per_unit ASC;
