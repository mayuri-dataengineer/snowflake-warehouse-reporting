CREATE OR REPLACE VIEW reporting.monthly_claims AS
SELECT
  f.claim_month,
  d.plan_id,
  COUNT(*)              AS claim_count,
  SUM(f.claim_amount)   AS total_claim_amount,
  COUNT(DISTINCT f.member_key) AS member_count
FROM warehouse.fact_claims f
JOIN warehouse.dim_member d ON f.member_key = d.member_key
GROUP BY f.claim_month, d.plan_id;
