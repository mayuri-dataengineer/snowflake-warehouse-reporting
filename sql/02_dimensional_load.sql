-- Latest record per member wins; duplicates never reach the warehouse.
MERGE INTO warehouse.dim_member d
USING (
  SELECT member_id, full_name, plan_id
  FROM staging.members
  QUALIFY ROW_NUMBER() OVER (PARTITION BY member_id ORDER BY updated_at DESC) = 1
) s
ON d.member_id = s.member_id
WHEN MATCHED THEN UPDATE SET full_name = s.full_name, plan_id = s.plan_id
WHEN NOT MATCHED THEN INSERT (member_id, full_name, plan_id)
  VALUES (s.member_id, s.full_name, s.plan_id);
