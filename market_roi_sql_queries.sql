
CREATE TABLE campaign_performance (
    campaign_id                         TEXT,
    product_id                          TEXT,
    budget                              NUMERIC,
    clicks                              INTEGER,
    conversions                         INTEGER,
    revenue_generated                   NUMERIC,
    roi                                 NUMERIC,
    customer_id                         TEXT,
    subscription_tier                   TEXT,
    subscription_length                 INTEGER,
    flash_sale_id                       TEXT,
    discount_level                      NUMERIC,
    units_sold                          INTEGER,
    bundle_id                           TEXT,
    bundle_price                        NUMERIC,
    customer_satisfaction_post_refund   NUMERIC,
    common_keywords                     TEXT
);

SELECT * FROM campaign_performance;

--Finding Duplicates
SELECT *, COUNT(*)
FROM campaign_performance
GROUP BY 
    campaign_id, product_id, budget, clicks, conversions, revenue_generated, roi,
    customer_id, subscription_tier, subscription_length,
    flash_sale_id, discount_level, units_sold, bundle_id, bundle_price,
    customer_satisfaction_post_refund, common_keywords
HAVING COUNT(*) > 1;

DELETE FROM campaign_performance a
USING campaign_performance b
WHERE 
    a.ctid > b.ctid
    AND a.campaign_id = b.campaign_id
    AND a.product_id = b.product_id
    AND a.budget = b.budget
    AND a.clicks = b.clicks
    AND a.conversions = b.conversions
    AND a.revenue_generated = b.revenue_generated
    AND a.roi = b.roi
    AND a.customer_id = b.customer_id
    AND a.subscription_tier = b.subscription_tier
    AND a.subscription_length = b.subscription_length
    AND a.flash_sale_id = b.flash_sale_id
    AND a.discount_level = b.discount_level
    AND a.units_sold = b.units_sold
    AND a.bundle_id = b.bundle_id
    AND a.bundle_price = b.bundle_price
    AND a.customer_satisfaction_post_refund = b.customer_satisfaction_post_refund
    AND a.common_keywords = b.common_keywords;


--Find Null / Blank Values
SELECT *
FROM campaign_performance
WHERE budget IS NULL 
   OR clicks IS NULL 
   OR TRIM(campaign_id) = '';
   
-- 1. Overall campaign KPIs
SELECT 
    SUM(budget) AS total_spend,
    SUM(revenue_generated) AS total_revenue,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    ROUND((SUM(revenue_generated) - SUM(budget)) / SUM(budget), 3) AS overall_roi,
    ROUND(SUM(conversions)::NUMERIC / SUM(clicks), 3) AS conversion_rate
FROM campaign_performance;


--2.Top 10 campaigns by ROI
SELECT campaign_id,
       SUM(budget) AS spend,
       SUM(revenue_generated) AS revenue,
       ROUND((SUM(revenue_generated)-SUM(budget))/SUM(budget), 3) AS roi
FROM campaign_performance
GROUP BY campaign_id
ORDER BY roi DESC
LIMIT 10;


--3. Top products by revenue
SELECT product_id,
       SUM(revenue_generated) AS revenue,
       SUM(units_sold) AS units
FROM campaign_performance
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 10;

--4. Discount impact on ROI
SELECT discount_level,
       SUM(budget) AS spend,
       SUM(revenue_generated) AS revenue,
       ROUND((SUM(revenue_generated)-SUM(budget))/SUM(budget), 3) AS roi
FROM campaign_performance
GROUP BY discount_level
ORDER BY discount_level;


