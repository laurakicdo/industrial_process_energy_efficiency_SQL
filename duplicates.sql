SELECT
  record_id,
  COUNT(*) AS occurrences
FROM
  `process-energy-efficiency.production_operations_data.energy_data`
GROUP BY
  record_id
HAVING
  COUNT(*) > 1;

  