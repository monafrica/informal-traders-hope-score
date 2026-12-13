-- HOW TO RUN
-- 1. Create a PostgreSQL table named synthetic_trader_data.
-- 2. Import demo/synthetic_trader_data.csv into the table.
-- 3. Run the queries below in pgAdmin.
--
-- This dataset is fictional and does not represent research findings.

-- Synthetic data only. These are not research findings.
-- SQL dialect: PostgreSQL
-- Assumes the CSV has been imported as synthetic_trader_data.

-- Count traders and calculate average revenue by business type.
SELECT
    business_type,
    COUNT(*) AS trader_count,
    ROUND(AVG(monthly_revenue_usd), 2) AS avg_monthly_revenue_usd
FROM synthetic_trader_data
GROUP BY business_type
ORDER BY trader_count DESC, business_type;

-- Compare bank account access and mobile money use.
SELECT
    has_bank_account,
    uses_mobile_money,
    COUNT(*) AS trader_count
FROM synthetic_trader_data
GROUP BY has_bank_account, uses_mobile_money
ORDER BY has_bank_account, uses_mobile_money;

-- Fictional demo data, not research findings.
SELECT
    has_bank_account,
    uses_mobile_money,
    COUNT(*) AS trader_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS percentage
FROM public.synthetic_trader_data
GROUP BY has_bank_account, uses_mobile_money
ORDER BY has_bank_account, uses_mobile_money;

-- Validate fictional-data counts against the Power BI dashboard.
SELECT
    COUNT(*) AS total,
    COUNT(*) FILTER (WHERE has_bank_account = 'No') AS no_bank,
    COUNT(*) FILTER (WHERE uses_mobile_money = 'Yes') AS mobile_money
FROM public.synthetic_trader_data;
