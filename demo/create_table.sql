-- PostgreSQL table for fictional demo data.
-- Run this once in a new database, then import synthetic_trader_data.csv.

CREATE TABLE synthetic_trader_data (
    interview_id TEXT,
    age_group TEXT,
    gender TEXT,
    business_type TEXT,
    has_bank_account TEXT,
    uses_mobile_money TEXT,
    monthly_revenue_usd NUMERIC,
    uncertainty_response TEXT,
    optimism_score INTEGER,
    recovery_score INTEGER,
    independence_score INTEGER,
    final_hope_score TEXT
);
