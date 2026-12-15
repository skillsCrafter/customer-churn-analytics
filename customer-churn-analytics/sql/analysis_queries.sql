SELECT 
    COUNT(*) AS total_customers,
    SUM(churn) AS total_non_responders,
    ROUND(100.0 * SUM(churn) / COUNT(*), 2) AS non_response_rate_percentage,
    COUNT(*) - SUM(churn) AS total_responders,
    ROUND(100.0 * (COUNT(*) - SUM(churn)) / COUNT(*), 2) AS response_rate_percentage
FROM customers;


SELECT 
    policy_type,
    COUNT(*) AS policy_count,
    ROUND(AVG(annual_premium), 2) AS avg_annual_premium,
    MIN(annual_premium) AS min_annual_premium,
    MAX(annual_premium) AS max_annual_premium
FROM policies
GROUP BY policy_type
ORDER BY avg_annual_premium DESC;


SELECT 
    p.policy_type,
    COUNT(*) AS total_customers,
    SUM(c.churn) AS non_responders_customers,
    ROUND(100.0 * SUM(c.churn) / COUNT(*), 2) AS non_response_rate_pct
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
GROUP BY p.policy_type
ORDER BY non_response_rate_pct DESC;


SELECT 
    p.renew_offer_type,
    COUNT(*) AS total_customers,
    SUM(c.churn) AS non_responders_count,
    ROUND(100.0 * SUM(c.churn) / COUNT(*), 2) AS non_response_rate_pct,
    ROUND(AVG(p.annual_premium), 2) AS avg_annual_premium
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
GROUP BY p.renew_offer_type
ORDER BY non_response_rate_pct DESC;


SELECT 
    p.sales_channel,
    COUNT(*) AS total_customers,
    SUM(c.churn) AS non_responders_customers,
    ROUND(100.0 * SUM(c.churn) / COUNT(*), 2) AS non_response_rate_pct,
    ROUND(AVG(p.customer_lifetime_value), 2) AS avg_clv
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
GROUP BY p.sales_channel
ORDER BY non_response_rate_pct DESC;


SELECT 
    cl.open_complaints,
    COUNT(*) AS total_customers,
    SUM(c.churn) AS non_responders_customers,
    ROUND(100.0 * SUM(c.churn) / COUNT(*), 2) AS non_response_rate_pct
FROM customers c
INNER JOIN claims cl ON c.customer_id = cl.customer_id
GROUP BY cl.open_complaints
ORDER BY cl.open_complaints ASC;


SELECT 
    c.customer_id,
    c.state,
    c.employment_status,
    p.policy_type,
    p.annual_premium,
    p.customer_lifetime_value,
    cl.open_complaints,
    cl.total_claim_amount
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
INNER JOIN claims cl ON c.customer_id = cl.customer_id
WHERE c.churn = 0 
  AND cl.open_complaints >= 2 
  AND cl.total_claim_amount > 1000
ORDER BY cl.total_claim_amount DESC
LIMIT 10;


SELECT 
    p.coverage,
    COUNT(*) AS customer_count,
    ROUND(AVG(p.annual_premium), 2) AS avg_annual_premium,
    ROUND(AVG(cl.total_claim_amount), 2) AS avg_claim_payout
FROM policies p
INNER JOIN claims cl ON p.policy_id = cl.policy_id
GROUP BY p.coverage
HAVING AVG(p.annual_premium) > 1000
ORDER BY avg_annual_premium DESC;


SELECT 
    CASE 
        WHEN income = 0 THEN 'Zero Reported Income'
        WHEN income < 30000 THEN 'Low Income (< $30,000)'
        WHEN income BETWEEN 30000 AND 70000 THEN 'Middle Income ($30,000 - $70,000)'
        ELSE 'High Income (> $70,000)'
    END AS income_tier,
    COUNT(*) AS total_customers,
    SUM(churn) AS non_responders_customers,
    ROUND(100.0 * SUM(churn) / COUNT(*), 2) AS non_response_rate_pct
FROM customers
GROUP BY income_tier
ORDER BY non_response_rate_pct DESC;


SELECT 
    c.customer_id,
    c.state,
    c.education,
    c.employment_status,
    p.policy_id,
    p.coverage,
    p.annual_premium,
    p.customer_lifetime_value
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
ORDER BY p.customer_lifetime_value DESC
LIMIT 10;


SELECT 
    c.customer_id,
    c.state,
    c.churn,
    cl.months_since_last_claim,
    cl.total_claim_amount,
    cl.vehicle_class
FROM customers c
LEFT JOIN claims cl ON c.customer_id = cl.customer_id
ORDER BY cl.total_claim_amount DESC
LIMIT 10;


SELECT 
    vehicle_class,
    COUNT(*) AS claims_count,
    ROUND(SUM(total_claim_amount), 2) AS total_claims_paid,
    ROUND(AVG(total_claim_amount), 2) AS avg_claim_payout
FROM claims
GROUP BY vehicle_class
ORDER BY total_claims_paid DESC;


SELECT 
    c.customer_id,
    c.state,
    p.policy_type,
    cl.open_complaints,
    cl.total_claim_amount,
    c.churn
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
INNER JOIN claims cl ON c.customer_id = cl.customer_id
WHERE cl.open_complaints >= 1 
  AND cl.total_claim_amount > 500
ORDER BY cl.total_claim_amount DESC
LIMIT 10;


SELECT 
    p.policy_type,
    COUNT(DISTINCT p.policy_id) AS total_policies,
    ROUND(SUM(p.annual_premium), 2) AS total_annualized_premiums,
    ROUND(SUM(cl.total_claim_amount), 2) AS total_claims_paid,
    ROUND(100.0 * SUM(cl.total_claim_amount) / SUM(p.annual_premium), 2) AS claim_to_annual_premium_pct
FROM policies p
INNER JOIN claims cl ON p.policy_id = cl.policy_id
GROUP BY p.policy_type
ORDER BY claim_to_annual_premium_pct DESC;


SELECT 
    c.customer_id,
    c.state,
    c.employment_status,
    p.policy_type,
    p.coverage,
    p.annual_premium,
    p.customer_lifetime_value,
    cl.open_complaints,
    c.churn
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
INNER JOIN claims cl ON c.customer_id = cl.customer_id
WHERE p.customer_lifetime_value > 20000
ORDER BY p.customer_lifetime_value DESC
LIMIT 10;
