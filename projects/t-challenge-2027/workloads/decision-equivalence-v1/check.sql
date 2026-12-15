-- First database-native correctness slice; not a new production optimizer.
WITH residuals AS (
  SELECT scenario, slot, east_old, west_old, east_new, west_new,
    80*c + 60*d AS shared_cap,
    CASE WHEN 80*c < 60*d THEN 80*c ELSE 60*d END AS survivor_cap,
    CASE WHEN east_old > 100*a THEN east_old-100*a ELSE 0 END AS old_e,
    CASE WHEN west_old > 100*b THEN west_old-100*b ELSE 0 END AS old_w,
    CASE WHEN east_new > 100*a THEN east_new-100*a ELSE 0 END AS new_e,
    CASE WHEN west_new > 100*b THEN west_new-100*b ELSE 0 END AS new_w
  FROM tc_demand CROSS JOIN tc_counts
), membership AS (
  SELECT scenario, slot, east_old, west_old, east_new, west_new,
    CASE WHEN east_old<=160 AND west_old<=160
      AND east_old+old_w<=shared_cap AND west_old+old_e<=shared_cap
      AND old_e+old_w<=survivor_cap THEN 1 ELSE 0 END AS old_ok,
    CASE WHEN east_new<=160 AND west_new<=160
      AND east_new+new_w<=shared_cap AND west_new+new_e<=shared_cap
      AND new_e+new_w<=survivor_cap THEN 1 ELSE 0 END AS new_ok
  FROM residuals
), per_slot AS (
  SELECT scenario, slot,
    MAX(CASE WHEN east_old<>east_new OR west_old<>west_new THEN 1 ELSE 0 END) AS changed,
    SUM(old_ok) AS old_admissible, SUM(new_ok) AS new_admissible,
    SUM(CASE WHEN old_ok<>new_ok THEN 1 ELSE 0 END) AS changed_memberships,
    MAX(east_new+west_new-east_old-west_old) AS demand_delta_wh
  FROM membership GROUP BY scenario, slot
)
SELECT scenario, COUNT(*) AS slots, SUM(changed) AS changed_slots,
  SUM(old_admissible) AS old_admissible, SUM(new_admissible) AS new_admissible,
  SUM(changed_memberships) AS changed_memberships, SUM(demand_delta_wh) AS demand_delta_wh
FROM per_slot GROUP BY scenario ORDER BY scenario;
