# Industrial Process Energy Efficiency (SQL & BigQuery)

BigQuery SQL &amp; Google Sheets analysis of 15,000 industrial production records evaluating specific energy (energy_per_unit), operating modes, shifts/lines, and thermal-flow conditions—showing High_Throughput achieves the lowest energy per unit via scale.

**Tools:** BigQuery, SQL, Google Sheets  
**Dataset:** *Intelligent Production Operations Dataset* (Kaggle — 15,000 production records, 49 original columns)

## Executive Summary

This project evaluates 15,000 industrial production records using **BigQuery SQL** and **Google Sheets** to identify how specific energy consumption (`energy_per_unit`), output volume, shift/line scheduling, and thermal-fluid operating conditions drive process efficiency. Contrary to the assumption that `Energy_Efficient` mode minimizes energy intensity, **`High_Throughput` mode delivers the lowest specific energy (`17.095` full dataset / `17.104` filtered thermal-flow sample)** alongside the highest average production volume (`119.81`), highest flow rate (`70.06`), lowest process temperature (`78.63`), smallest process-to-coolant thermal gradient (`56.34`), and peak production efficiency (`99.0%`). Across shifts and production lines, per-run efficiency metrics remain highly uniform, indicating that cumulative energy and downtime differences stem from operating volume rather than shift-level inefficiencies. Expanding `High_Throughput` operating windows where quality and capacity limits allow—and auditing `Energy_Efficient` control rules—offers the most direct path to reducing energy per unit produced.

## Main Objective

Evaluate how specific energy consumption (`energy_per_unit`) and power usage vary across operating modes, shifts/production lines, and thermal/process conditions to identify practical process efficiency opportunities.

## Key Research Questions

* **Question 1 (Operating Modes):** How do `energy_per_unit`, `power_consumption`, `production_volume`, and `production_efficiency` compare across `operation_mode`?
* **Question 2 (Shifts & Lines):** Which `shift` and `production_line` combinations show the best vs. worst specific energy (`energy_per_unit`) and output/downtime patterns?
* **Question 3 (Process & Thermal Conditions):** How do key process variables (such as `process_temperature`, `coolant_temperature`, or `flow_rate`) relate to `energy_per_unit` or `production_efficiency`?

## Dataset & Exploratory Data Analysis (EDA)

The Kaggle *Intelligent Production Operations Dataset* contains 15,000 industrial production records across 49 columns covering machine conditions, environmental measurements, process parameters, production performance, energy consumption, quality indicators, reliability measures, resource utilization, operational costs, measurable benefits, and categorical operation modes.

### 1. Select Relevant Columns (15 of 49)
[Create new table code](./create_new_table.sql)

* **Identifiers & Context:** `record_id`, `production_line`, `shift`, `operation_mode`
* **Energy & Output:** `power_consumption`, `energy_per_unit`, `production_volume`, `throughput_rate`, `production_efficiency`, `downtime_minutes`
* **Process & Thermal Variables:** `process_temperature`, `coolant_temperature`, `ambient_temperature`, `flow_rate`, `machine_utilization`

### 2. Check for Duplicates
[Check for duplicates code](./duplicates.sql)

No duplicate `record_id values` were found across the 15,000 rows.

### 3. Check Null and Non-Positive Values
[Check for null and zero values code](./null_zero_values.sql)

Missing values appear only in three sensor columns: `process_temperature` (396 nulls), `coolant_temperature` (341 nulls), and `flow_rate` (358 nulls). Core energy, power, and volume fields have zero nulls or non-positive values, so rows with missing thermal/flow readings are retained for non-thermal queries and filtered (IS NOT NULL) specifically in Question 3.

### 4. Check Min, Average, and Max Ranges
[Min, max and avg code](./min_avg_max.sql)

**Metric &emsp;&emsp;&emsp;&emsp;&emsp;  Min &ensp;&ensp;&ensp; Avg &ensp;&ensp;&ensp; Max** <br>
Energy per unit &ensp; 11.614 &emsp; 17.696 &emsp; 20.00 <br>
Power &emsp;&emsp;&emsp;&emsp;&emsp; 13.65 &emsp; 19.78 &emsp; 25.00 <br>
Volume &emsp;&emsp;&emsp;&emsp;&ensp; 74.36&emsp; 111.73 &emsp; 150.00 <br>
Process temp &emsp;&emsp; 60.44 &emsp; 79.10 &emsp; 98.36 <br>
Flow &emsp;&emsp;&emsp;&emsp;&emsp;&emsp; 46.26 &emsp; 67.80 &emsp; 75.00 <br>

No extreme outliers were found in the core analytical variables.

## Analysis & Findings

### Question 1: Operating Modes
[Question 1 code](./operating_modes.sql)

![alt text](specific_energy_and_volume_by_mode.png)

* **Balanced Production Dominates Frequency, While High Throughput Leads in Output & Specific Energy:** <br>
`Balanced_Production` is the most common mode (5,250 records, 35% of the dataset), yet `High_Throughput` achieves the highest average `production_volume` (119.81) and the lowest `avg_energy_per_unit` (17.095), outperforming `Energy_Efficient` (18.156 energy per unit and 104.58 average volume).

* **Economies of Scale Explain the Specific Energy Advantage:** <br>
Although `High_Throughput` draws the highest average `power_consumption` (20.43), producing more units per interval spreads energy across higher output, lowering specific energy compared to `Energy_Efficient` (19.09 average power, but 18.156 energy per unit).

* **Production Efficiency Remains High Across All Modes:** <br>
Average `production_efficiency` stays between 98.70 and 99.00 across every mode, showing that higher throughput in this dataset does not come at the expense of efficiency.

* **Ceiling / Range Check:** <br>
Every operating mode reaches a `max_energy_per_unit` of 20.0, while `min_energy_per_unit` is lowest under `High_Throughput` (11.614).

### Question 2: Shifts & Production Lines
[Question 2 code](./shifts_and_lines.sql)

![alt text](records_by_shift_line.png)

* **All Five Production Lines Operate Across Every Shift, With Higher Activity During Daytime Shifts:** <br>
Every shift runs `Line_A` through `Line_E`, with `Morning` (6,039 records, 40.3%) and `Afternoon` (5,681 records, 37.9%) carrying roughly twice the operating volume of `Night` (3,280 records, 21.9%).

* **Per-Record Performance Is Highly Consistent Across All 15 Combinations:** <br>
Average specific energy (17.580 to 17.842), power consumption (19.71 to 19.86), production volume (110.54 to 112.77), downtime (20.93 to 21.70 min), and production efficiency (98.86% to 98.95%) vary within narrow ranges across every shift and line pairing.

* **Even Within Tight Ranges, Volume Still Tracks Lower Specific Energy:** <br>
The lowest specific energy occurs on `Night` – `Line_D` (17.580, paired with the highest average volume at 112.77), while the highest occurs on `Night` – `Line_C` (17.842, paired with the lowest average volume at 110.54).

* **Cumulative Shift Totals Reflect Scheduling Volume Rather Than Shift Inefficiency:** <br>
Higher total energy consumption, production volume, and cumulative downtime on `Morning` and `Afternoon` shifts stem from higher record counts (1,114–1,241 per line vs. 622–701 on Night), meaning improvements should focus on operating-mode selection rather than targeting a specific shift or line.

### Question 3: Process & Thermal Conditions
[Question 3 code](./process_thermal_conditions.sql)

![alt text](flow_and_specific_energy_by_mode.png)

* **High Throughput Combines the Coolest Process Temp, Smallest Delta, and Highest Flow:** <br>
`High_Throughput` records the lowest average process temperature (78.63), smallest temperature difference relative to coolant (56.34), and highest flow rate (70.06), pairing with the lowest specific energy (17.104) and highest efficiency (99.00).

* **Energy Efficient Shows Higher Thermal Delta and Specific Energy:** <br>
`Energy_Efficient` has the highest average process temperature (79.46), largest coolant temperature delta (57.12), lowest flow rate (65.35), and highest specific energy (18.159), reinforcing that lower nominal power draw does not translate to better per-unit energy efficiency here.

* **Balanced Production Remains Most Frequent Despite Higher Specific Energy:** <br>
`Balanced_Production` accounts for the largest share of valid records (4,842 out of 13,933), yet averages 17.830 in specific energy and 67.68 in flow rate—sitting behind `High_Throughput` and `Precision_Quality` (17.485 specific energy, 68.74 flow rate) on per-unit energy performance.

## Conclusions & Recommendations

### Conclusions
* **High Throughput Is the Strongest Overall Mode in This Dataset:** It achieves the lowest specific energy (17.095 across all 15,000 rows; 17.104 across 13,933 complete thermal/flow rows), highest production volume (119.81), highest flow rate (70.06), lowest process temperature (78.63), smallest process-to-coolant delta (56.34), and top efficiency (99.00%), challenging the assumption that Energy_Efficient mode is leaner per unit produced.

* **Per-Unit Performance Is Steady Across Shifts and Lines:** Across all 15 shift-line combinations, average specific energy (17.580–17.842), power (19.71–19.86), volume (110.54–112.77), and downtime (20.93–21.70 min) vary within tight bands; higher Morning (6,039) and Afternoon (5,681) totals come from higher record counts than Night (3,280) rather than worse per-unit efficiency.

* **Specific Energy Tracks Output and Flow Rather Than Raw Power Draw Alone:** Higher average total power in High_Throughput (20.43) is offset by higher output volume and flow rate, resulting in lower energy consumed per unit.

### Recommendations

* **Evaluate Expanding High Throughput Operating Windows:** Where equipment capacity, safety limits, and quality specifications allow, test shifting suitable batches from Balanced_Production or Energy_Efficient toward High_Throughput to capture lower specific energy and higher output.

* **Review Energy Efficient Mode Operating Rules:** Audit why Energy_Efficient runs at higher average process temperature (79.46) and lower flow rate (65.35) with higher specific energy (18.159) so its operating logic aligns with per-unit energy efficiency goals.

* **Focus Shift-Level Improvements on Total Volume and Sensor Completeness:** Because per-run metrics are consistent across shifts and lines, focus scheduling decisions on overall operating volume and address the ~2.3%–2.6% missing sensor readings (process_temperature, coolant_temperature, flow_rate) to keep process monitoring reliable.
  
