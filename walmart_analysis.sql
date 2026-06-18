-- ============================================================
-- WALMART SALES DATA — SQL PORTFOLIO PROJECT
-- Analyst : Praful Gohil
-- Tool    : MySQL
-- Dataset : Kaggle — Walmart Sales Data (5000+ transactions)
-- ============================================================


-- ============================================================
-- ANALYSIS 1 — TOTAL REVENUE
-- Business Question: What is the overall revenue generated?
-- ============================================================

SELECT SUM(quantity_sold * unit_price) AS total_revenue
FROM walmart;

-- RESULT  : $15,263,601.45 (15.26 Million)
-- INSIGHT : This is the baseline benchmark for all further analysis.


-- ============================================================
-- ANALYSIS 2 — REVENUE BY PRODUCT
-- Business Question: Which product generates highest revenue?
-- ============================================================

SELECT product_name,
       SUM(unit_price * quantity_sold) AS total_revenue,
       SUM(quantity_sold) AS total_quantity_sold
FROM walmart
GROUP BY product_name
ORDER BY total_revenue DESC;

-- RESULT  : TV = $2.04M (Highest), Laptop = $1.70M (Lowest)
-- INSIGHT : TV leads in revenue despite not having highest quantity sold.
--           Fridge sells most units but generates less revenue than TV.
--           Laptop underperforms in both revenue and quantity — needs promotional support.


-- ============================================================
-- ANALYSIS 3 — CATEGORY CONTRIBUTION %
-- Business Question: What % of total revenue does each category contribute?
-- ============================================================

WITH overall_revenue AS (
    SELECT category,
           SUM(quantity_sold * unit_price) AS category_revenue
    FROM walmart
    GROUP BY category
)
SELECT category,
       ROUND((category_revenue / (SELECT SUM(quantity_sold * unit_price) FROM walmart)) * 100, 2) AS contribution_pct
FROM overall_revenue
ORDER BY contribution_pct DESC;

-- RESULT  : Electronics ~52%, Appliances ~48%
-- INSIGHT : Near-equal split shows balanced category performance.
--           Both categories are critical revenue drivers.


-- ============================================================
-- ANALYSIS 4 — PRODUCT CONTRIBUTION %
-- Business Question: Which individual product contributes most?
-- ============================================================

WITH product_wise_contribution AS (
    SELECT product_name,
           SUM(quantity_sold * unit_price) AS revenue
    FROM walmart
    GROUP BY product_name
)
SELECT product_name,
       ROUND((revenue / (SELECT SUM(quantity_sold * unit_price) FROM walmart)) * 100, 2) AS contribution_pct
FROM product_wise_contribution
ORDER BY contribution_pct DESC;

-- RESULT  : TV=13.43%, Tablet=13.08%, Fridge=12.70%, Smartphone=12.65%, Laptop=11.20%
-- INSIGHT : All products between 11-14% — diversified revenue stream reduces risk.
--           Laptop needs attention to close the performance gap with TV.


-- ============================================================
-- ANALYSIS 5 — TOP 10 CUSTOMERS BY REVENUE
-- Business Question: Who are our highest value customers?
-- ============================================================

SELECT customer_id,
       SUM(quantity_sold * unit_price) AS total_revenue
FROM walmart
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;

-- RESULT  : Customer 9835 = $25,862 (Highest), Customer 9199 = $17,924 (Rank 10)
-- INSIGHT : Top customer generates 44% more than rank 10 customer.
--           These top 10 should get VIP loyalty rewards, birthday greetings,
--           and exclusive offers to maximize retention and reduce acquisition cost.


-- ============================================================
-- ANALYSIS 6 — BOTTOM 10 CUSTOMERS BY REVENUE
-- Business Question: Which customers contribute least?
-- ============================================================

SELECT customer_id,
       SUM(quantity_sold * unit_price) AS total_revenue
FROM walmart
GROUP BY customer_id
ORDER BY total_revenue ASC
LIMIT 10;

-- RESULT  : Customer 8605 = $50.10 (Lowest), Customer 7756 = $96.97 (Rank 10)
-- INSIGHT : Bottom customers show revenue as low as $50 vs top at $25,862.
--           Targeted feedback campaign can identify pain points and
--           convert low-engagement customers into repeat buyers.


-- ============================================================
-- ANALYSIS 7 — INVENTORY & STOCKOUT ANALYSIS BY WEEKDAY ⭐ KEY FINDING
-- Business Question: On which days do stockouts occur during peak sales?
-- ============================================================

SELECT weekday,
       SUM(quantity_sold * unit_price) AS total_revenue,
       stockout_indicator,
       holiday_indicator,
       SUM(forecasted_demand - actual_demand) AS demand_supply_gap
FROM walmart
GROUP BY weekday, stockout_indicator, holiday_indicator
ORDER BY total_revenue DESC;

-- RESULT  : Monday & Thursday = Highest revenue but stockouts occurring
--           Friday = Surplus inventory but lowest sales
--           Tuesday = High demand but negative supply gap (-3,157)
-- INSIGHT : CRITICAL FINDING — Monday/Thursday stockouts mean actual sales
--           potential is even higher if inventory was sufficient.
--           Friday has overstock waste — classic inventory mismanagement.
-- RECOMMENDATION : Reallocate Friday inventory to Monday & Thursday.
--                  This can recover lost sales and optimize working capital.


-- ============================================================
-- ANALYSIS 8 — CUSTOMER ORDER FREQUENCY VS REVENUE
-- Business Question: Do frequent customers always generate more revenue?
-- ============================================================

SELECT customer_id,
       COUNT(*) AS total_orders,
       SUM(quantity_sold * unit_price) AS total_revenue
FROM walmart
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;

-- RESULT  : Customer 9835 (4 orders) = $25,862 HIGHEST revenue
--           Customer 5067 (5 orders) = $7,736 LOWEST in top 10
-- INSIGHT : Frequency does NOT equal value.
--           Two separate strategies needed:
--           1) VIP treatment for high-value low-frequency customers
--           2) Upselling for high-frequency low-value customers


-- ============================================================
-- ANALYSIS 9 — PAYMENT METHOD PREFERENCE
-- Business Question: Which payment method do customers prefer?
-- ============================================================

SELECT payment_method,
       COUNT(*) AS total_transactions
FROM walmart
GROUP BY payment_method
ORDER BY COUNT(*) DESC;

-- RESULT  : Credit Card=1281, Digital Wallet=1263, Cash=1246, Debit Card=1210
-- INSIGHT : All 4 methods near-equal — no single method dominates.
--           Walmart should continue supporting all payment options equally
--           to avoid alienating any customer segment.


-- ============================================================
-- ANALYSIS 10 — CUSTOMER LOYALTY LEVEL ANALYSIS
-- Business Question: Which loyalty tier generates most revenue?
-- ============================================================

SELECT customer_loyalty_level,
       COUNT(*) AS total_customers,
       SUM(unit_price * quantity_sold) AS total_revenue
FROM walmart
GROUP BY customer_loyalty_level
ORDER BY total_revenue DESC;

-- RESULT  : Platinum=1299 customers, $4.01M revenue (Highest)
--           Gold=1160 customers, $3.53M revenue (Lowest - Double underperformance)
-- INSIGHT : Gold tier has BOTH lowest customer count AND lowest revenue.
--           Recommendation: Silver-to-Gold upgrade campaign needed.
--           Improving Gold tier retention could unlock $500K+ additional revenue.


-- ============================================================
-- KEY FINDINGS SUMMARY
-- ============================================================
-- 1. TV drives 13.43% revenue — promote bundles & accessories
-- 2. Laptop underperforms at 11.20% — run targeted promotions
-- 3. Monday & Thursday stockouts — increase inventory 20-30%
-- 4. Friday oversupply — reallocate inventory to peak days
-- 5. Customer 9835 highest value — VIP treatment needed
-- 6. Gold loyalty tier double underperforms — upgrade campaign needed
-- 7. All payment methods balanced — maintain all 4 options
-- ============================================================
