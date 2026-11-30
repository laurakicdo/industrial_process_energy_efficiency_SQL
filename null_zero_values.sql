SELECT
  COUNT(*) AS total_rows,
  COUNTIF(energy_per_unit IS NULL) AS null_energy_per_unit,
  COUNTIF(energy_per_unit <= 0) AS non_positive_energy_per_unit,
  COUNTIF(power_consumption IS NULL) AS null_power_consumption,
  COUNTIF(power_consumption <= 0) AS non_positive_power_consumption,
  COUNTIF(production_volume IS NULL) AS null_production_volume,
  COUNTIF(production_volume <= 0) AS non_positive_production_volume,
  COUNTIF(process_temperature IS NULL) AS null_process_temp,
  COUNTIF(coolant_temperature IS NULL) AS null_coolant_temp,
  COUNTIF(flow_rate IS NULL) AS null_flow_rate

FROM
  `process-energy-efficiency.production_operations_data.energy_data`;