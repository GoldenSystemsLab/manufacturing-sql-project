-- MANUFACTURING PERFORMANCE & ENERGY: SQL REVISION MINI-PROJECT
-- MySQL-compatible practice dataset. All data are synthetic.
-- Safe to run separately from Alex's Parks and Recreation database.
-- Re-running resets only the manufacturing_sql_revision database.

DROP DATABASE IF EXISTS manufacturing_sql_data;
CREATE DATABASE manufacturing_sql_data;
USE manufacturing_sql_data;

CREATE TABLE machines (
    machine_id INT PRIMARY KEY,
    machine_name VARCHAR(50) NOT NULL,
    production_line VARCHAR(30) NOT NULL
);

CREATE TABLE production_runs (
    run_id INT PRIMARY KEY,
    machine_id INT NOT NULL,
    run_date DATE NOT NULL,
    shift_name VARCHAR(10) NOT NULL,
    operating_temp_c DECIMAL(5,1) NOT NULL,
    units_produced INT NOT NULL,
    defective_units INT NOT NULL,
    energy_kwh DECIMAL(8,1) NOT NULL,
    FOREIGN KEY (machine_id) REFERENCES machines(machine_id)
);

CREATE TABLE maintenance_events (
    event_id INT PRIMARY KEY,
    machine_id INT NOT NULL,
    event_date DATE NOT NULL,
    maintenance_type VARCHAR(30) NOT NULL,
    downtime_hours DECIMAL(5,1) NOT NULL,
    FOREIGN KEY (machine_id) REFERENCES machines(machine_id)
);

INSERT INTO machines (machine_id, machine_name, production_line) VALUES
(1, 'Press A', 'Forming'),
(2, 'Press B', 'Forming'),
(3, 'Cutter C', 'Finishing');

INSERT INTO production_runs
(run_id, machine_id, run_date, shift_name, operating_temp_c, units_produced, defective_units, energy_kwh) VALUES
(1, 1, '2026-12-01', 'Day',   60.0, 120,  3, 240.0),
(2, 2, '2026-12-01', 'Night', 78.0, 100,  9, 300.0),
(3, 3, '2026-12-01', 'Day',   65.0, 140,  4, 260.0),
(4, 1, '2026-12-03', 'Night', 64.0, 110,  4, 238.0),
(5, 2, '2026-12-03', 'Day',   82.0,  95,  8, 295.0),
(6, 3, '2026-12-03', 'Night', 66.0, 135,  3, 255.0),
(7, 1, '2026-12-05', 'Day',   58.0, 125,  2, 246.0),
(8, 2, '2026-12-05', 'Night', 80.0, 105, 10, 315.0),
(9, 3, '2026-12-05', 'Day',   68.0, 145,  5, 270.0),
(10, 1, '2026-12-07', 'Night', 61.0, 115, 3, 240.0),
(11, 2, '2026-12-07', 'Day',   79.0,  98, 7, 300.0),
(12, 3, '2026-12-07', 'Night', 67.0, 138, 4, 266.0);

INSERT INTO maintenance_events
(event_id, machine_id, event_date, maintenance_type, downtime_hours) VALUES
(1, 1, '2026-12-02', 'Planned', 1.5),
(2, 2, '2026-12-04', 'Breakdown', 4.5),
(3, 3, '2026-12-06', 'Planned', 1.0),
(4, 2, '2026-12-08', 'Breakdown', 3.0);

-- SETUP CHECK: Expected counts are 3 machines, 12 production runs, 4 maintenance events.
SELECT 'machines' AS dataset, COUNT(*) AS row_count FROM machines
UNION ALL
SELECT 'production_runs', COUNT(*) FROM production_runs
UNION ALL
SELECT 'maintenance_events', COUNT(*) FROM maintenance_events;

-- YOUR REVISION CHALLENGES:
-- 1) SELECT/FROM/alias/ORDER BY/LIMIT: show the 5 latest runs,
--    renaming run_date to production_date.
-- 2) DISTINCT/WHERE: identify the distinct shifts. Then show only
--    Night-shift runs where operating temperature exceeds 70 C.
-- 3) String functions: display each machine as an uppercase label
--    in the form 'PRESS A - FORMING' using UPPER() and CONCAT().
-- 4) JOIN: list each production run with its machine name and
--    production line, and calculate good_units = units_produced - defective_units.
-- 5) GROUP BY/HAVING: show total units, total defects, and total energy
--    per machine. Keep only machines with more than 15 total defects.
--    Sort by total defects descending.
-- 6) CASE: label each run 'High defect rate' if defective_units /
--    units_produced >= 0.05, otherwise 'Normal'. Avoid integer pitfalls.
-- 7) Subquery: find runs that used more energy (kWh) than the
--    average energy use of all production runs.
-- 8) Window function: assign ROW_NUMBER() to each machine's runs,
--    most recent date first (PARTITION BY machine_id).
-- 9) UNION ALL: create one chronological event log combining
--    run_date and event_date, with machine_id and an event label
--    'Production' or 'Maintenance'. Both SELECTs need matching columns.
-- 10) Final business question: calculate each machine's defect rate (%)
--     and kWh per good unit. Which machine should be investigated first?
--     Optional: use downtime from maintenance_events as supporting context.
-- Note: joining two fact tables (runs and maintenance) directly can multiply
-- rows. Aggregate separately before joining combined machine summaries.


