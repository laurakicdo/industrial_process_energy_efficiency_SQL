SELECT
  ROUND(MIN(energy_per_unit), 3) AS min_energy_per_unit,
  ROUND(AVG(energy_per_unit), 3) AS avg_energy_per_unit,
  ROUND(MAX(energy_per_unit), 3) AS max_energy_per_unit,
  ROUND(MIN(power_consumption), 2) AS min_power,
  ROUND(AVG(power_consumption), 2) AS avg_power,
  ROUND(MAX(power_consumption), 2) AS max_power,
  ROUND(MIN(production_volume), 2) AS min_volume,
  ROUND(AVG(production_volume), 2) AS avg_volume,
  ROUND(MAX(production_volume), 2) AS max_volume,
  ROUND(MIN(process_temperature), 2) AS min_proc_temp,
  ROUND(AVG(process_temperature), 2) AS avg_proc_temp,
  ROUND(MAX(process_temperature), 2) AS max_proc_temp,
  ROUND(MIN(flow_rate), 2) AS min_flow,
  ROUND(AVG(flow_rate), 2) AS avg_flow,
  ROUND(MAX(flow_rate), 2) AS max_flow
FROM `process-energy-efficiency.production_operations_data.energy_data` 