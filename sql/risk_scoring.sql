-- ============================================================================
-- Part 2: Telco Churn Risk Scoring & Retention Action Plan
-- Source: Active/retained accounts from expanded-future-511221-k9.Telco.Customer_churn
-- ============================================================================

-- Step 1 & 2: Filter to active customers and flag each of the 4 churn drivers
-- (1 = matches risk signal, 0 = doesn't)
WITH customer_flags AS (
  SELECT
    *,
    CASE WHEN tenure <= 12 THEN 1 ELSE 0 END AS year_1,
    CASE WHEN internetService = 'Fiber optic' THEN 1 ELSE 0 END AS fiber_,
    CASE WHEN contract = 'Month-to-month' THEN 1 ELSE 0 END AS month_to_month,
    CASE WHEN paymentMethod = 'Electronic check' THEN 1 ELSE 0 END AS electronic_check
  FROM `expanded-future-511221-k9.Telco.Customer_churn`
  WHERE Churn = false
),

-- Step 2 (continued): Carry forward recurring billing and sum flags into a 0-4 risk score
customer_flags_summary AS (
  SELECT
    customerID,
    monthlyCharges,
    year_1,
    fiber_,
    month_to_month,
    electronic_check,
    year_1 + fiber_ + month_to_month + electronic_check AS total_flags
  FROM customer_flags
),

-- Step 3: Bucket customers into 3 retention tiers based on total_flags
customer_risk_level AS (
  SELECT
    *,
    CASE
      WHEN total_flags <= 1 THEN 'Low Risk'
      WHEN total_flags = 2 THEN 'Medium Risk'
      ELSE 'High Risk'
    END AS risk_level
  FROM customer_flags_summary
);

-- Step 4: Risk-tier scoreboard (headcount, share, and recurring revenue at risk)
SELECT
  risk_level,
  COUNT(*) AS customer_count,
  ROUND(COUNT(*) / SUM(COUNT(*)) OVER() * 100, 2) AS share_pct,
  ROUND(SUM(monthlyCharges), 2) AS monthly_revenue_at_risk,
  ROUND(SUM(monthlyCharges) * 12, 2) AS annualized_revenue_at_risk
FROM customer_risk_level
GROUP BY risk_level
ORDER BY share_pct DESC;

-- Step 5: Driver percentage within High Risk 
SELECT
  COUNT(*) AS high_risk_accounts,
  ROUND(AVG(month_to_month) * 100, 2) AS pct_month_to_month,
  ROUND(AVG(electronic_check) * 100, 2) AS pct_electronic_check,
  ROUND(AVG(fiber_) * 100, 2) AS pct_fiber_optic,
  ROUND(AVG(year_1) * 100, 2) AS pct_year_1
FROM customer_risk_level
WHERE risk_level = 'High Risk';

-- Step 6: Prioritized High-Risk outreach queue 
SELECT
  customerID,
  total_flags,
  monthlyCharges,
  ROUND(monthlyCharges * 12, 2) AS annualized_charges,
  ROW_NUMBER() OVER (ORDER BY monthlyCharges DESC, customerID) AS call_priority
FROM customer_risk_level
WHERE risk_level = 'High Risk'
ORDER BY monthlyCharges DESC;
