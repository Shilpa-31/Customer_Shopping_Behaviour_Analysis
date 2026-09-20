-- FEATURE ENGINEERING

SELECT * FROM public.customer_shopping_behavior;

-- Step 1: Create frequency score
-- Quarterly = every 3 months and Every 3 Months is same thing
-- Bi-Weekly = Fortnightly so lets combine together
CREATE VIEW customer_features AS
SELECT *,
    CASE 
        WHEN frequency_of_purchases = 'Weekly' THEN 52
        WHEN frequency_of_purchases IN ('Bi-Weekly', 'Fortnightly') THEN 26
        WHEN frequency_of_purchases = 'Monthly' THEN 12
        WHEN frequency_of_purchases IN ('Quarterly', 'Every 3 Months') THEN 4
        WHEN frequency_of_purchases = 'Annually' THEN 1
    END AS freq_score
FROM customer_shopping_behavior;


-- Step 2: Create high spender label
CREATE VIEW customer_labeled AS
WITH threshold AS (
    SELECT percentile_cont(0.75) 
    WITHIN GROUP (ORDER BY purchase_amount) AS threshold_val
    FROM customer_shopping_behavior
)
SELECT f.*,
       CASE 
           WHEN f.purchase_amount >= t.threshold_val THEN 1
           ELSE 0
       END AS high_spender
FROM customer_features f, threshold t;


-- Step 3: Create high frequency label
CREATE VIEW customer_final AS
WITH freq_threshold AS (
    SELECT percentile_cont(0.75) 
    WITHIN GROUP (ORDER BY freq_score) AS threshold_val
    FROM customer_features
)
SELECT l.*,
       CASE 
           WHEN l.freq_score >= f.threshold_val THEN 1
           ELSE 0
       END AS high_frequency
FROM customer_labeled l, freq_threshold f;

-- Reading 'customer_final' table
SELECT * FROM public.customer_final
