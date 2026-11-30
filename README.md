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

No duplicate record_id values were found across the 15,000 rows.

### 3. Check Null and Non-Positive Values
[Check for null and zero values code](./null_zero_values.sql)

Missing values appear only in three sensor columns: `process_temperature` (396 nulls), `coolant_temperature` (341 nulls), and `flow_rate` (358 nulls). Core energy, power, and volume fields have zero nulls or non-positive values, so rows with missing thermal/flow readings are retained for non-thermal queries and filtered (IS NOT NULL) specifically in Question 3.

### 4. Check Min, Average, and Max Ranges
[Min, max and avg code](./min_avg_max.sql)

**Metric	            Min	      Avg      	Max**
Energy per unit	  11.614	   17.696	   20.00
Power	            13.65	     19.78     25.00
Volume	          74.36	    111.73	  150.00
Process temp    	60.44    	79.10    	98.36
Flow	            46.26	    67.80	    75.00

No extreme outliers were found in the core analytical variables.

## Analysis & Findings

### Question 1: Operating Modes
[Question 1 code](./operating _modes.sql)


![alt text](specific_energy_and_volume_by_mode.png)

* **Balanced Production Dominates Frequency, While High Throughput Leads in Output & Specific Energy:**
  `Balanced_Production` is the most common mode (5,250 records, 35% of the dataset), yet High_Throughput achieves the highest average production_volume (119.81) and the lowest avg_energy_per_unit (17.095), outperforming Energy_Efficient (18.156 energy per unit and 104.58 average volume).

* **Economies of Scale Explain the Specific Energy Advantage:**
  Although High_Throughput draws the highest average power_consumption (20.43), producing more units per interval spreads energy across higher output, lowering specific energy compared to Energy_Efficient (19.09 average power, but 18.156 energy per unit).

* **Production Efficiency Remains High Across All Modes:**
  Average production_efficiency stays between 98.70 and 99.00 across every mode, showing that higher throughput in this dataset does not come at the expense of efficiency.

* **Ceiling / Range Check:**
  Every operating mode reaches a max_energy_per_unit of 20.0, while min_energy_per_unit is lowest under High_Throughput (11.614).
  
