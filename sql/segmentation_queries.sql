SELECT * FROM public.customer_shopping_behavior;

-- Customer Segmentation Distribution(Rule-based)
SELECT 
    CASE 
        WHEN purchase_amount > 75 AND freq_score > 20 THEN 'VIP Customers'
        WHEN freq_score > 40 THEN 'Frequent Buyers'
        WHEN purchase_amount < 40 THEN 'Low-Value Customers'
        ELSE 'Occasional Customers'
    END AS segment,
    COUNT(*) AS total_customers,
    ROUND(AVG(purchase_amount), 2) AS avg_spending
FROM customer_final
GROUP BY segment
ORDER BY avg_spending DESC;