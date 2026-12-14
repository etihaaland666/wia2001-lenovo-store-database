-- =====================================================================
-- 00_run_all.sql · Rebuild the whole database from scratch
-- Lenovo Exclusive Store, Mid Valley · OCC 7 Team 3 · WIA2001
-- Owner:  Yong Jun Onn
-- Run as: lenovo_store (never SYSTEM). Open this file in SQL Developer
--         and press F5 (Run Script).
--
-- @@ looks for each file in the same folder as this script, so it works
-- on every member's laptop, wherever the shared folder is.
--
-- Order matters:
--   01  tables first, because everything else needs them
--   05  views and triggers before the seed data, so seeded sales reduce
--       stock and mark serial units Sold, as they would in real life
--   02  sample data
-- 03_dml.sql, 04_queries.sql and 06_tests.sql are NOT run here. Run them
-- on their own, after a rebuild, so the tests always start from the same
-- data (01 -> 05 -> 02).
-- =====================================================================

SET SERVEROUTPUT ON
SET ECHO ON

PROMPT ===== 01_ddl.sql: tables and constraints =====
@@01_ddl.sql

PROMPT ===== 05_views_triggers.sql: views and triggers =====
@@05_views_triggers.sql

PROMPT ===== 02_seed.sql: sample data =====
@@02_seed.sql

PROMPT ===== Rebuild finished. Row counts: =====
SELECT 'staff' AS table_name, COUNT(*) AS row_count FROM staff
UNION ALL SELECT 'customer',      COUNT(*) FROM customer
UNION ALL SELECT 'supplier',      COUNT(*) FROM supplier
UNION ALL SELECT 'inventory',     COUNT(*) FROM inventory
UNION ALL SELECT 'serial_unit',   COUNT(*) FROM serial_unit
UNION ALL SELECT 'supply_order',  COUNT(*) FROM supply_order
UNION ALL SELECT 'purchase',      COUNT(*) FROM purchase
UNION ALL SELECT 'purchase_line', COUNT(*) FROM purchase_line
UNION ALL SELECT 'return_refund', COUNT(*) FROM return_refund;
