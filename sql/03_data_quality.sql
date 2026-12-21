-- 1. Duplicate claim ids (must return 0 rows)
SELECT claim_id, COUNT(*) c FROM warehouse.fact_claims
GROUP BY claim_id HAVING c > 1;

-- 2. Orphan claims with no member (must return 0 rows)
SELECT COUNT(*) AS orphan_claims
FROM warehouse.fact_claims f
LEFT JOIN warehouse.dim_member d ON f.member_key = d.member_key
WHERE d.member_key IS NULL;

-- 3. Negative amounts (must return 0 rows)
SELECT COUNT(*) AS negative_amounts
FROM warehouse.fact_claims WHERE claim_amount < 0;
