/*
============================================================
E-COMMERCE CUSTOMER RETENTION & SALES ANALYTICS PROJECT
============================================================

Project objective:
Use SQL to analyze customer behavior, purchasing patterns,
promotion sensitivity, subscription behavior, loyalty, and
customer value for a D2C fashion business.

Database table used throughout:
    cleaned_dataset

IMPORTANT:
- Column names containing spaces are wrapped in double quotes.
- Run the sections one at a time while learning.
- Some metrics such as retention and CLV are constructed from
  behavioral data because the dataset has no timestamps/churn labels.
============================================================
*/


/*
============================================================
SECTION 1: BASIC DATASET EXPLORATION
============================================================
*/

/* 1. Check the total number of customer records */
SELECT COUNT(*) AS total_customers
FROM cleaned_dataset;


/* 2. Preview the dataset */
SELECT *
FROM cleaned_dataset
LIMIT 10;


/* 3. Check the number of unique customers */
SELECT COUNT(DISTINCT CustomerID) AS unique_customers
FROM cleaned_dataset;


/* 4. Check the number of unique locations */
SELECT COUNT(DISTINCT Location) AS unique_locations
FROM cleaned_dataset;


/* 5. Check the number of unique product categories */
SELECT COUNT(DISTINCT Category) AS unique_categories
FROM cleaned_dataset;


/*
============================================================
SECTION 2: CUSTOMER DEMOGRAPHICS
============================================================
*/

/* 6. Customer distribution by gender */
SELECT Gender,
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY Gender
ORDER BY total_customers DESC;


/* 7. Customer distribution by age category */
SELECT Age_Category,
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY Age_Category
ORDER BY total_customers DESC;


/* 8. Average purchase amount by gender */
SELECT Gender,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_purchase_amount
FROM cleaned_dataset
GROUP BY Gender
ORDER BY avg_purchase_amount DESC;


/* 9. Average purchase amount by age category */
SELECT Age_Category,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_purchase_amount
FROM cleaned_dataset
GROUP BY Age_Category
ORDER BY avg_purchase_amount DESC;


/*
============================================================
SECTION 3: SALES & PURCHASE BEHAVIOR
============================================================
*/

/* 10. Overall purchase metrics */
SELECT COUNT(*) AS total_records,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_purchase_amount,
       MIN("Purchase Amount") AS minimum_purchase,
       MAX("Purchase Amount") AS maximum_purchase,
       ROUND(SUM("Purchase Amount")::numeric, 2) AS total_purchase_value
FROM cleaned_dataset;


/* 11. Purchase amount by product category */
SELECT Category,
       COUNT(*) AS total_purchases,
       ROUND(SUM("Purchase Amount")::numeric, 2) AS total_revenue,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_order_value
FROM cleaned_dataset
GROUP BY Category
ORDER BY total_revenue DESC;


/* 12. Top purchased items */
SELECT "Item Purchased",
       COUNT(*) AS total_purchases,
       ROUND(SUM("Purchase Amount")::numeric, 2) AS total_revenue
FROM cleaned_dataset
GROUP BY "Item Purchased"
ORDER BY total_purchases DESC;


/* 13. Revenue by location */
SELECT Location,
       COUNT(*) AS total_purchases,
       ROUND(SUM("Purchase Amount")::numeric, 2) AS total_revenue
FROM cleaned_dataset
GROUP BY Location
ORDER BY total_revenue DESC;


/* 14. Revenue by season */
SELECT Season,
       COUNT(*) AS total_purchases,
       ROUND(SUM("Purchase Amount")::numeric, 2) AS total_revenue
FROM cleaned_dataset
GROUP BY Season
ORDER BY total_revenue DESC;


/*
============================================================
SECTION 4: PURCHASE FREQUENCY
============================================================
*/

/* 15. Distribution of purchase frequency */
SELECT "Frequency of Purchases",
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY "Frequency of Purchases"
ORDER BY "Frequency of Purchases";


/* 16. Average previous purchases by frequency */
SELECT "Frequency of Purchases",
       COUNT(*) AS total_customers,
       ROUND(AVG("Previous Purchases")::numeric, 2) AS avg_previous_purchases
FROM cleaned_dataset
GROUP BY "Frequency of Purchases"
ORDER BY "Frequency of Purchases";


/*
============================================================
SECTION 5: SUBSCRIPTION ANALYSIS
============================================================
*/

/* 17. Subscription status distribution */
SELECT "Subscription Status",
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY "Subscription Status"
ORDER BY total_customers DESC;


/* 18. Subscription status vs average purchase amount */
SELECT "Subscription Status",
       COUNT(*) AS total_customers,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_purchase_amount,
       ROUND(AVG("Previous Purchases")::numeric, 2) AS avg_previous_purchases
FROM cleaned_dataset
GROUP BY "Subscription Status"
ORDER BY avg_purchase_amount DESC;


/* 19. Subscription status vs purchase frequency */
SELECT "Subscription Status",
       "Frequency of Purchases",
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY "Subscription Status",
         "Frequency of Purchases"
ORDER BY "Subscription Status",
         total_customers DESC;


/*
============================================================
SECTION 6: PROMOTION & DISCOUNT ANALYSIS
============================================================
*/

/* 20. Customers who used a promo code */
SELECT "Promo Code Used",
       COUNT(*) AS total_customers,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_purchase_amount
FROM cleaned_dataset
GROUP BY "Promo Code Used"
ORDER BY total_customers DESC;


/* 21. Discount usage */
SELECT "Discount Applied",
       COUNT(*) AS total_customers,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_purchase_amount
FROM cleaned_dataset
GROUP BY "Discount Applied"
ORDER BY total_customers DESC;


/* 22. Promo sensitivity distribution */
SELECT Promo_Sensitivity,
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY Promo_Sensitivity
ORDER BY total_customers DESC;


/* 23. Promo sensitivity vs average purchase amount */
SELECT Promo_Sensitivity,
       COUNT(*) AS total_customers,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_purchase_amount,
       ROUND(AVG("Previous Purchases")::numeric, 2) AS avg_previous_purchases
FROM cleaned_dataset
GROUP BY Promo_Sensitivity
ORDER BY avg_previous_purchases DESC;


/*
============================================================
SECTION 7: LOYALTY ANALYSIS
============================================================
*/

/* 24. Loyalty_Def_1 distribution */
SELECT Loyalty_Def_1,
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY Loyalty_Def_1
ORDER BY Loyalty_Def_1;


/* 25. Loyalty_Def_2 distribution */
SELECT Loyalty_Def_2,
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY Loyalty_Def_2
ORDER BY Loyalty_Def_2;


/* 26. Loyalty vs previous purchases */
SELECT Loyalty_Def_1,
       COUNT(*) AS total_customers,
       ROUND(AVG("Previous Purchases")::numeric, 2) AS avg_previous_purchases
FROM cleaned_dataset
GROUP BY Loyalty_Def_1
ORDER BY avg_previous_purchases DESC;


/* 27. Loyalty vs purchase frequency */
SELECT Loyalty_Def_1,
       "Frequency of Purchases",
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY Loyalty_Def_1,
         "Frequency of Purchases"
ORDER BY Loyalty_Def_1,
         total_customers DESC;


/*
============================================================
SECTION 8: THE BUSINESS QUESTION WE STARTED WITH
============================================================
*/

/*
Business question:
Does subscription status and loyalty level relate to
previous purchasing behavior?

This is the query we developed during the project.
*/
SELECT "Subscription Status",
       Loyalty_Def_1,
       ROUND(AVG("Previous Purchases")::numeric, 2) AS avg_previous_purchases,
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY "Subscription Status",
         Loyalty_Def_1
ORDER BY "Subscription Status",
         Loyalty_Def_1;


/*
============================================================
SECTION 9: CASE STATEMENTS — CUSTOMER SEGMENTATION
============================================================
*/

/*
Create simple purchase-frequency segments.

This converts a numerical/behavioral measure into
business-friendly customer groups.
*/
SELECT CustomerID,
       "Previous Purchases",
       CASE
           WHEN "Previous Purchases" <= 5 THEN 'Low'
           WHEN "Previous Purchases" <= 15 THEN 'Medium'
           ELSE 'High'
       END AS purchase_history_segment
FROM cleaned_dataset;


/* Count customers in each purchase-history segment */
SELECT CASE
           WHEN "Previous Purchases" <= 5 THEN 'Low'
           WHEN "Previous Purchases" <= 15 THEN 'Medium'
           ELSE 'High'
       END AS purchase_history_segment,
       COUNT(*) AS total_customers
FROM cleaned_dataset
GROUP BY CASE
             WHEN "Previous Purchases" <= 5 THEN 'Low'
             WHEN "Previous Purchases" <= 15 THEN 'Medium'
             ELSE 'High'
         END
ORDER BY total_customers DESC;


/*
============================================================
SECTION 10: CUSTOMER VALUE ANALYSIS
============================================================
*/

/*
Because the dataset does not contain a reliable historical
revenue timeline, we construct a simple behavioral value
proxy using purchase amount and previous purchases.

This is NOT accounting-grade CLV.
It is a portfolio-project analytical proxy.
*/

/* 28. Customer value proxy */
SELECT CustomerID,
       "Purchase Amount",
       "Previous Purchases",
       ROUND(
           ("Purchase Amount" * ("Previous Purchases" + 1))::numeric,
           2
       ) AS customer_value_proxy
FROM cleaned_dataset
ORDER BY customer_value_proxy DESC;


/* 29. Average customer value proxy */
SELECT ROUND(
           AVG(
               ("Purchase Amount" * ("Previous Purchases" + 1))
           )::numeric,
           2
       ) AS avg_customer_value_proxy
FROM cleaned_dataset;


/*
============================================================
SECTION 11: CUSTOMER VALUE SEGMENTATION
============================================================
*/

/* 30. Create high / medium / low value segments */
SELECT CustomerID,
       "Purchase Amount",
       "Previous Purchases",
       CASE
           WHEN ("Purchase Amount" * ("Previous Purchases" + 1)) < 500
               THEN 'Low Value'
           WHEN ("Purchase Amount" * ("Previous Purchases" + 1)) < 1500
               THEN 'Medium Value'
           ELSE 'High Value'
       END AS customer_value_segment
FROM cleaned_dataset;


/*
============================================================
SECTION 12: RETENTION-RISK ANALYSIS
============================================================
*/

/*
The raw dataset has no churn label and no timestamps.

Therefore, we create a behavioral retention-risk proxy.

Low purchase history + low frequency can indicate customers
who may need retention attention.

This should be described as a "retention-risk proxy", not
actual churn prediction.
*/

SELECT CustomerID,
       "Previous Purchases",
       "Frequency of Purchases",
       "Subscription Status",
       Promo_Sensitivity,
       CASE
           WHEN "Previous Purchases" <= 5
                AND "Frequency of Purchases" IN
                    ('Weekly', 'Fortnightly')
               THEN 'High Attention'
           WHEN "Previous Purchases" <= 10
               THEN 'Medium Attention'
           ELSE 'Low Attention'
       END AS retention_risk_segment
FROM cleaned_dataset;


/*
============================================================
SECTION 13: RETENTION SEGMENT SUMMARY
============================================================
*/

SELECT CASE
           WHEN "Previous Purchases" <= 5
               THEN 'High Risk'
           WHEN "Previous Purchases" <= 10
               THEN 'Medium Risk'
           ELSE 'Low Risk'
       END AS retention_risk,
       COUNT(*) AS total_customers,
       ROUND(AVG("Purchase Amount")::numeric, 2) AS avg_purchase_amount
FROM cleaned_dataset
GROUP BY CASE
             WHEN "Previous Purchases" <= 5
                 THEN 'High Risk'
             WHEN "Previous Purchases" <= 10
                 THEN 'Medium Risk'
             ELSE 'Low Risk'
         END
ORDER BY total_customers DESC;


/*
============================================================
SECTION 14: SUBQUERIES
============================================================
*/

/*
Business question:
Which customers have purchased more than the average
number of previous purchases?
*/

SELECT CustomerID,
       "Previous Purchases"
FROM cleaned_dataset
WHERE "Previous Purchases" >
      (
          SELECT AVG("Previous Purchases")
          FROM cleaned_dataset
      )
ORDER BY "Previous Purchases" DESC;


/*
Business question:
Which categories have above-average purchase amounts?
*/

SELECT Category,
       AVG("Purchase Amount") AS avg_purchase_amount
FROM cleaned_dataset
GROUP BY Category
HAVING AVG("Purchase Amount") >
       (
           SELECT AVG("Purchase Amount")
           FROM cleaned_dataset
       )
ORDER BY avg_purchase_amount DESC;


/*
============================================================
SECTION 15: CTEs
============================================================
*/

/*
CTE = Common Table Expression.

We first calculate customer-level metrics, then segment
customers using those metrics.
*/

WITH customer_metrics AS
(
    SELECT CustomerID,
           "Purchase Amount",
           "Previous Purchases",
           Promo_Sensitivity,
           "Subscription Status"
    FROM cleaned_dataset
)

SELECT CustomerID,
       "Purchase Amount",
       "Previous Purchases",
       CASE
           WHEN "Previous Purchases" <= 5
               THEN 'Low Engagement'
           WHEN "Previous Purchases" <= 15
               THEN 'Medium Engagement'
           ELSE 'High Engagement'
       END AS engagement_segment
FROM customer_metrics;


/*
============================================================
SECTION 16: CTE — CUSTOMER VALUE RANKING
============================================================
*/

WITH customer_value AS
(
    SELECT CustomerID,
           ROUND(
               ("Purchase Amount" *
                ("Previous Purchases" + 1))::numeric,
               2
           ) AS customer_value
    FROM cleaned_dataset
)

SELECT CustomerID,
       customer_value
FROM customer_value
ORDER BY customer_value DESC;


/*
============================================================
SECTION 17: WINDOW FUNCTIONS
============================================================
*/

/*
Rank customers by their estimated value.

Unlike GROUP BY, window functions keep individual rows.
*/

SELECT CustomerID,
       "Purchase Amount",
       "Previous Purchases",
       ROUND(
           ("Purchase Amount" *
            ("Previous Purchases" + 1))::numeric,
           2
       ) AS customer_value,

       RANK() OVER
       (
           ORDER BY
           ("Purchase Amount" *
            ("Previous Purchases" + 1)) DESC
       ) AS customer_rank

FROM cleaned_dataset;


/*
============================================================
SECTION 18: RANK CUSTOMERS WITHIN EACH CATEGORY
============================================================
*/

SELECT CustomerID,
       Category,
       "Purchase Amount",

       RANK() OVER
       (
           PARTITION BY Category
           ORDER BY "Purchase Amount" DESC
       ) AS category_rank

FROM cleaned_dataset;


/*
============================================================
SECTION 19: TOP CUSTOMERS PER CATEGORY
============================================================
*/

WITH ranked_customers AS
(
    SELECT CustomerID,
           Category,
           "Purchase Amount",

           RANK() OVER
           (
               PARTITION BY Category
               ORDER BY "Purchase Amount" DESC
           ) AS category_rank

    FROM cleaned_dataset
)

SELECT CustomerID,
       Category,
       "Purchase Amount",
       category_rank
FROM ranked_customers
WHERE category_rank <= 5
ORDER BY Category,
         category_rank;


/*
============================================================
SECTION 20: COMPARE CUSTOMER PURCHASE AGAINST CATEGORY AVERAGE
============================================================
*/

SELECT CustomerID,
       Category,
       "Purchase Amount",

       ROUND(
           AVG("Purchase Amount") OVER
           (
               PARTITION BY Category
           )::numeric,
           2
       ) AS category_average

FROM cleaned_dataset;


/*
============================================================
SECTION 21: CUSTOMER PERFORMANCE VS OVERALL AVERAGE
============================================================
*/

SELECT CustomerID,
       "Purchase Amount",
       ROUND(
           AVG("Purchase Amount") OVER ()::numeric,
           2
       ) AS overall_average_purchase,

       "Purchase Amount"
       - AVG("Purchase Amount") OVER ()
       AS difference_from_average

FROM cleaned_dataset;


/*
============================================================
SECTION 22: FINAL CUSTOMER SEGMENTATION
============================================================
*/

/*
A practical four-part segmentation:

1. High Value + High Engagement
2. High Value + Low Engagement
3. Low Value + High Engagement
4. Low Value + Low Engagement

The exact thresholds should be validated from the dataset.
*/

WITH customer_metrics AS
(
    SELECT CustomerID,

           ("Purchase Amount" *
            ("Previous Purchases" + 1))
            AS customer_value,

           "Previous Purchases"

    FROM cleaned_dataset
)

SELECT CustomerID,
       customer_value,
       "Previous Purchases",

       CASE
           WHEN customer_value >= 1500
                AND "Previous Purchases" > 10
               THEN 'Champions'

           WHEN customer_value >= 1500
                AND "Previous Purchases" <= 10
               THEN 'High Value - At Risk'

           WHEN customer_value < 1500
                AND "Previous Purchases" > 10
               THEN 'Loyal - Low Value'

           ELSE 'Low Value - Low Engagement'
       END AS customer_segment

FROM customer_metrics;


/*
============================================================
SECTION 23: FINAL SEGMENT SUMMARY
============================================================
*/

WITH customer_segments AS
(
    SELECT CustomerID,

           CASE
               WHEN
                   ("Purchase Amount" *
                    ("Previous Purchases" + 1)) >= 1500
                   AND "Previous Purchases" > 10
                   THEN 'Champions'

               WHEN
                   ("Purchase Amount" *
                    ("Previous Purchases" + 1)) >= 1500
                   AND "Previous Purchases" <= 10
                   THEN 'High Value - At Risk'

               WHEN
                   ("Purchase Amount" *
                    ("Previous Purchases" + 1)) < 1500
                   AND "Previous Purchases" > 10
                   THEN 'Loyal - Low Value'

               ELSE 'Low Value - Low Engagement'
           END AS customer_segment,

           "Purchase Amount"

    FROM cleaned_dataset
)

SELECT customer_segment,
       COUNT(*) AS total_customers,
       ROUND(AVG("Purchase Amount")::numeric, 2)
           AS avg_purchase_amount
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_customers DESC;


/*
============================================================
SECTION 24: BUSINESS QUESTIONS FOR FINAL ANALYSIS
============================================================

Use the queries above to answer these questions:

1. Which customer segment is the largest?

2. Which segment has the highest average purchase amount?

3. Are subscribed customers more valuable than non-subscribed
   customers?

4. Does higher purchase history correspond to higher loyalty?

5. Are highly promo-sensitive customers less valuable?

6. Which product categories generate the highest revenue?

7. Which age category has the highest purchasing activity?

8. Which locations generate the most revenue?

9. Which customers appear to require retention attention?

10. Which customer segment should receive the highest
    retention priority?

============================================================
SECTION 25: PROJECT-LEVEL BUSINESS RECOMMENDATIONS
============================================================

The final goal is NOT just to show SQL queries.

Use the results to create recommendations such as:

- Prioritize high-value customers with declining engagement
  for targeted retention campaigns.

- Avoid blanket discounting when customers already show
  strong purchase behavior.

- Use customer segments to personalize promotional offers.

- Encourage high-frequency customers to subscribe if the
  analysis shows a positive relationship between subscription
  and purchasing behavior.

- Treat high promo-sensitive customers differently from
  loyal customers who purchase without discounts.

============================================================
IMPORTANT PROJECT NOTE
============================================================

This dataset does NOT provide true longitudinal customer
retention data because it lacks reliable transaction
timestamps and explicit churn labels.

Therefore:

- Do not claim "actual churn prediction".
- Do not claim "true customer lifetime value".
- Clearly describe constructed metrics as behavioral proxies.

This makes the analysis more statistically honest and
defensible during an interview.

============================================================
END OF SQL PROJECT
============================================================
