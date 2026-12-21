CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS warehouse;
CREATE SCHEMA IF NOT EXISTS reporting;

CREATE TABLE IF NOT EXISTS warehouse.dim_member (
  member_key NUMBER AUTOINCREMENT PRIMARY KEY,
  member_id  VARCHAR NOT NULL,
  full_name  VARCHAR,
  plan_id    VARCHAR
);
CREATE TABLE IF NOT EXISTS warehouse.fact_claims (
  claim_id     VARCHAR PRIMARY KEY,
  member_key   NUMBER REFERENCES warehouse.dim_member(member_key),
  claim_month  DATE,
  claim_amount NUMBER(12,2)
);
