-- Manufacturing Performance & Energy Analysis
-- SQL Basic and Intermediate Revision Project

USE manufacturing_sql_data;

-- Data Exploration
SELECT *
FROM machines
;

SELECT *
FROM maintenance_events
;

SELECT *
FROM production_runs
;

-- Counting the records in each IMPORT TABLE FROM
SELECT COUNT(*) AS total_machines
FROM machines;

SELECT COUNT(*) AS total_maintenance_events
FROM maintenance_events;

SELECT COUNT(*) AS total_production_runs
FROM production_runs;

-- Checking for duplicated or null valaues 
-- No Null values 
SELECT
    SUM(machine_id IS NULL) AS missing_machine_ids,
    SUM(run_date IS NULL) AS missing_dates,
    SUM(operating_temp_c IS NULL) AS missing_oper_temp,
    SUM(units_produced IS NULL) AS missing_units_produce,
    SUM(defective_units IS NULL) AS missing_defects,
    SUM(energy_kwh IS NULL) AS missing_energy
FROM production_runs
;

-- duplicate values 
SELECT machine_id, run_date, shift_name, COUNT(*)
FROM production_runs
GROUP BY machine_id, run_date, shift_name
HAVING COUNT(*) > 1
;

-- Invalid or unexpected values 
SELECT *
FROM production_runs
WHERE defective_units > units_produced
   OR defective_units < 0
   OR units_produced <= 0
   OR energy_kwh < 0
   ;

-- inconsistent categories
SELECT DISTINCT shift_name
FROM production_runs
;

-- Exercise 1: Find the five most recent production runs
SELECT *
FROM production_runs
ORDER BY run_date DESC
LIMIT 5
;

SELECT run_id, machine_id, run_date AS prod_date, units_produced AS Total_production, defective_units 
FROM production_runs
ORDER BY prod_date  DESC, run_id DESC
LIMIT 5
;

-- Exercise 2: Which production shifts have recorded operating temperatures above 75°C?
SELECT shift_name, operating_temp_c
FROM production_runs
WHERE operating_temp_c > 75
;

-- Which Night-shift production records experienced operating temperatures above 75°C
SELECT shift_name, operating_temp_c
FROM production_runs
WHERE operating_temp_c > 75
   AND shift_name = 'Night'
;

-- Using DISTINCT 
SELECT DISTINCT shift_name
FROM production_runs
;

-- Exercise 3: The manufacturing company's machine names need to be formatted consistently for reporting.
SELECT machine_id, UPPER(machine_name) AS new_machine_name, 
CONCAT(machine_id ,'_', UPPER(machine_name)) AS machine_label,
LENGTH(machine_name) AS name_length
FROM machines
;

-- Exercise 4: The production manager wants to see machine names alongside their production records 
-- instead of identifying machines only by their IDs.
SELECT *
FROM machines
;
SELECT *
FROM production_runs
;

SELECT m.machine_name, pr.run_date, pr.shift_name, pr.operating_temp_c, pr.units_produced, pr.defective_units, pr.energy_kwh
FROM production_runs as pr
JOIN machines as m
  ON pr.machine_id = m.machine_id
ORDER BY run_date DESC 
;

-- Exercise 5: Which machines have the highest total defects and energy consumption?
SELECT m.machine_name as machine_name, 
SUM(pr.defective_units) as Total_defects_units, 
SUM(pr.energy_kwh) as Total_energy_consumed
FROM production_runs as pr
JOIN machines as m
  ON pr.machine_id = m.machine_id
GROUP BY m.machine_id, machine_name
HAVING SUM(pr.defective_units) > 15
ORDER BY Total_defects_units DESC
;

-- Exercise 6: The quality manager wants to classify each production run according to its defect rate.
-- Use the calculation for the defect rate in the CASE Statement , as Defect_rate is an alias in the select statement 
SELECT run_id, machine_id, units_produced, defective_units, 
ROUND((defective_units/ units_produced) * 100, 2) as defect_rate,
CASE 
    WHEN defective_units/ units_produced * 100 > 5 THEN 'High Defect'
    WHEN defective_units/ units_produced * 100 >= 2  THEN 'Moderate Defect'
    ELSE 'Low Defect'
END AS quality_status
FROM production_runs
; 

-- Exercise 7: The production manager wants to identify production runs that consume more energy than the average production run.
SELECT AVG(energy_kwh)     # Average energy consumption
FROM production_runs
;

SELECT run_id, machine_id, energy_kwh
FROM production_runs
WHERE energy_kwh > (
    SELECT AVG(energy_kwh)
    FROM production_runs
)
ORDER BY energy_kwh DESC
;

-- Exercise 8: The production manager wants to see each machine's production history, with runs numbered from newest to oldest.
SELECT m.machine_id, pr.run_id, pr.run_date, pr.units_produced,
ROW_NUMBER() OVER(PARTITION BY pr.machine_id ORDER BY pr.run_date DESC, pr.run_id DESC) as run_rank
FROM production_runs as pr
JOIN machines as m
  ON pr.machine_id = m.machine_id
;

-- Exercise 9: The production manager wants to see both production activities and maintenance events in one chronological timeline to understand what happened in the factory.
SELECT machine_id,event_date, 'Maintenance' AS event_type
FROM maintenance_events
UNION ALL
SELECT machine_id, run_date as event_date, 'Production' AS event_type
FROM production_runs
ORDER BY event_date DESC
;

-- Exercise 10: The production manager wants to know which machine should receive priority attention to improve manufacturing quality and energy efficiency.
SELECT m.machine_id, m.machine_name, 
SUM(pr.Units_produced) as Total_units_produced, 
SUM(pr.defective_units) as Total_defective_units,
ROUND(SUM(pr.defective_units)/ SUM(pr.Units_produced) * 100, 2) AS Defect_rate, 
SUM(pr.energy_kwh) as total_energy_consumed,
ROUND(SUM(pr.energy_kwh)/ (SUM(pr.Units_produced) - SUM(pr.defective_units)),2) as Energy_consumed_per_units
FROM machines as m
JOIN production_runs as pr
    ON m.machine_id = pr.machine_id
Group By m.machine_id, m.machine_name
Order by defect_rate DESC
;




