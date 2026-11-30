SELECT
  operation_mode,
  COUNT(*) AS valid_records,
  ROUND(AVG(process_temperature), 2) AS avg_process_temp,
  ROUND(AVG(coolant_temperature), 2) AS avg_coolant_temp,
  ROUND(AVG(process_temperature - coolant_temperature), 2) AS avg_temp_delta,
  ROUND(AVG(flow_rate), 2) AS avg_flow_rate,
  ROUND(AVG(energy_per_unit), 3) AS avg_energy_per_unit,
  ROUND(AVG(production_efficiency), 2) AS avg_production_efficiency
FROM
  `process-energy-efficiency.production_operations_data.energy_data`
WHERE
  process_temperature IS NOT NULL
  AND coolant_temperature IS NOT NULL
  AND flow_rate IS NOT NULL
GROUP BY
  operation_mode
ORDER BY
  avg_energy_per_unit ASC;