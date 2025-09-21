USE project_customer_segmentation;
SELECT * FROM customer;

#1.How is the shopping distribution according to gender? 
SELECT 
    gender, 
    COUNT(*) AS total_transactions,
    ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM customer), 2) AS percentage
FROM customer
GROUP BY gender
ORDER BY total_transactions DESC;

#2. which gender did we sell more product to?
SELECT gender, 
       SUM(quantity) AS total_products_sold
FROM customer
GROUP BY gender
ORDER BY total_products_sold DESC
LIMIT 1;

SELECT 
    gender,
    SUM(quantity) AS total_products_sold,
    ROUND(
        (SUM(quantity) * 100.0 / (SELECT SUM(quantity) FROM customer)), 2
    ) AS percentage_share
FROM customer
GROUP BY gender
ORDER BY total_products_sold DESC
LIMIT 1;

#3.which gender generate more revenue?
SELECT 
    gender,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY gender
ORDER BY total_revenue DESC;

SELECT 
    gender,
    SUM(quantity * price) AS total_revenue,
    ROUND(100 * SUM(quantity * price) / (SELECT SUM(quantity * price) FROM customer), 2) AS revenue_percentage
FROM customer
GROUP BY gender
ORDER BY total_revenue DESC;

#4.Distribution of purchase categories relative to other columns?
#Distribution of categories by gender
SELECT  gender, category,
    COUNT(*) AS total_purchases,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_spent
FROM customer
GROUP BY gender, category
ORDER BY gender, total_spent DESC;

#Distribution of categories by payment method
SELECT 
    payment_method,
    category,
    COUNT(*) AS total_purchases,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_spent
FROM customer
GROUP BY payment_method, category
ORDER BY payment_method, total_spent DESC;

#Distribution of categories by shopping mall
SELECT 
    shopping_mall,
    category,
    COUNT(*) AS total_purchases,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_spent
FROM customer
GROUP BY shopping_mall, category
ORDER BY shopping_mall, total_spent DESC;

#5. How is the distribution according to age?
#Distribution of categories by age group
SELECT 
    CASE 
        WHEN age < 20 THEN 'Below 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50+'
    END AS age_group,
    category,
    COUNT(*) AS total_purchases,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_spent
FROM customer
GROUP BY age_group, category
ORDER BY age_group, total_spent DESC;

#6. Which  age category did we sell more products?
SELECT 
    CASE 
        WHEN age BETWEEN 0 AND 17 THEN '0-17'
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 60 THEN '46-60'
        ELSE '60+'
    END AS age_category,
    SUM(quantity) AS total_products_sold
FROM customer
GROUP BY age_category
ORDER BY total_products_sold DESC
LIMIT 1;

#7. Which age category generated more revenue?
SELECT 
    CASE 
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        WHEN age > 55 THEN '56+'
        ELSE 'Unknown'
    END AS age_category,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY age_category
ORDER BY total_revenue DESC;

#8. Query 8 and 4 are same

#9. Does the payment method have relation with other column?
#9.1 Payment Method And Gender
SELECT gender, payment_method, COUNT(*) AS total_transactions
FROM customer
GROUP BY gender, payment_method
ORDER BY gender, total_transactions DESC;

#9.2 Payment Method and Category
SELECT category, payment_method, COUNT(*) AS total_transactions
FROM customer
GROUP BY category, payment_method
ORDER BY category, total_transactions DESC;

#9.3 Payment Method and Shopping Mall
SELECT shopping_mall, payment_method, COUNT(*) AS total_transactions
FROM customer
GROUP BY shopping_mall, payment_method
ORDER BY shopping_mall, total_transactions DESC; 

#9.4 Payment Method and Age Group
SELECT 
    CASE 
        WHEN age < 20 THEN 'Under 20'
        WHEN age BETWEEN 20 AND 29 THEN '20s'
        WHEN age BETWEEN 30 AND 39 THEN '30s'
        WHEN age BETWEEN 40 AND 49 THEN '40s'
        ELSE '50+'
    END AS age_group,
    payment_method,
    COUNT(*) AS total_transactions
FROM customer
GROUP BY age_group, payment_method
ORDER BY age_group, total_transactions DESC;

#9.5 Payment Method and Average Spending
SELECT payment_method, 
       ROUND(AVG(quantity * price), 2) AS avg_spent
FROM customer
GROUP BY payment_method
ORDER BY avg_spent DESC;


#10. How is the distribution of the payment?
SELECT 
    payment_method,
    COUNT(*) AS total_transactions,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM customer), 2) AS percentage
FROM customer
GROUP BY payment_method
ORDER BY total_transactions DESC;