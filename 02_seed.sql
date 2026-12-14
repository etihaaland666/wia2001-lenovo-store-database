-- =====================================================================
-- 02_seed.sql · Sample data (INSERT)
-- Lenovo Exclusive Store, Mid Valley · OCC 7 Team 3 · WIA2001
-- Owner:    Peng Yi Hao  ·  Checked by: Yong Jun Onn
-- Run as:   lenovo_store (never SYSTEM), with F5 (Run Script)
-- Rule:     only the owner edits this file; others comment or send fixes.
-- ---------------------------------------------------------------------
-- To do:
--   Insert order: the manager (SupervisorID NULL), then supervisors, then other staff;
--     then customers, suppliers, inventory (opening QtyOnHand), serial units ('In stock');
--     then supply orders, purchases and their lines, and returns last.
--   Suggested counts: 8 staff, 15 customers, 6 suppliers, 25 items, 40 serial units,
--     15 supply orders, 30 purchases, about 60 purchase lines, 6 returns.
--   Dates: TO_DATE('2026-11-20 14:05','YYYY-MM-DD HH24:MI'). Spread purchases over
--     at least 3 days and 2 months, so the daily and monthly reports have something to group.
--   Returns: within 7 days of the purchase, laptop lines only (BR6); include one
--     rejected and one pending return.
--   The triggers from 05 are loaded before this file (see 00_run_all.sql), so
--     purchase lines reduce stock as they are inserted.
--   End the file with COMMIT;
-- =====================================================================

-- Example:
-- INSERT INTO staff (StaffID, FullName, PhoneNo, Username, PasswordHash, Role, SupervisorID, IncentiveRate)
-- VALUES ('S001', 'Manager Name', '0123456789', 'manager1', 'hash', 'Manager', NULL, 1.5);


COMMIT;
