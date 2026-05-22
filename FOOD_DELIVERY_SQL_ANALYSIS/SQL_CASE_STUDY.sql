USE zomato;

-- Q1: How many total items have people ordered in the entire app?
SELECT COUNT(*) AS total_items_ordered
FROM order_details;

-- Q2: How can I get a random list of 5 users to see a sample of customers?
SELECT *
FROM users
ORDER BY RAND()
LIMIT 5;

-- Q3: Which orders are missing a rating from the customer?
SELECT *
FROM orders
WHERE restaurant_rating IS NULL
   OR restaurant_rating = '';

-- Q4: How do I fill missing ratings with 0?
UPDATE orders
SET restaurant_rating = 0
WHERE restaurant_rating IS NULL
   OR restaurant_rating = '';

-- Q5: How many orders has each customer placed so far?
SELECT u.name, COUNT(*) AS order_count
FROM orders o
JOIN users u ON o.user_id = u.user_id
GROUP BY u.user_id, u.name;

-- Q6: How many different dishes does each restaurant have on its menu?
SELECT r.r_name, COUNT(DISTINCT m.f_id) AS total_dishes
FROM menu m
JOIN restaurants r ON m.r_id = r.r_id
GROUP BY r.r_id, r.r_name;

-- Q7: What is the total number of ratings and average score for every restaurant?
SELECT
    r.r_name,
    COUNT(*) AS num_votes,
    ROUND(AVG(o.restaurant_rating), 2) AS rating
FROM orders o
JOIN restaurants r ON o.r_id = r.r_id
WHERE o.restaurant_rating IS NOT NULL
GROUP BY o.r_id, r.r_name;

-- Q8: Which food item appears most often across all restaurant menus?
SELECT f.f_name, COUNT(*) AS menu_count
FROM menu m
JOIN food f ON m.f_id = f.f_id
GROUP BY m.f_id, f.f_name
ORDER BY menu_count DESC
LIMIT 1;

-- Q9: Which restaurant made the most money in July?
SELECT r.r_name, SUM(o.amount) AS revenue
FROM orders o
JOIN restaurants r ON o.r_id = r.r_id
WHERE MONTHNAME(DATE(o.date)) = 'July'
GROUP BY o.r_id, r.r_name
ORDER BY revenue DESC
LIMIT 1;

-- Q10: Which restaurants have made more than INR 1,500 in total sales?
SELECT r.r_name, SUM(o.amount) AS revenue
FROM orders o
JOIN restaurants r ON o.r_id = r.r_id
GROUP BY o.r_id, r.r_name
HAVING revenue > 1500;

-- Q11: Which users have signed up but never ordered?
SELECT u.user_id, u.name
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL;

-- Q12: What did User #5 eat between mid-May and mid-July of 2022?
SELECT o.order_id, f.f_name, o.date
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN food f ON od.f_id = f.f_id
WHERE o.user_id = 5
  AND o.date BETWEEN '2022-05-15' AND '2022-07-15';

-- Q13: For every customer, which dishes do they keep ordering?
SELECT
    u.user_id,
    u.name,
    f.f_id,
    f.f_name,
    COUNT(*) AS order_count
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_details od ON o.order_id = od.order_id
JOIN food f ON od.f_id = f.f_id
GROUP BY u.user_id, u.name, f.f_id, f.f_name
HAVING order_count > 1
ORDER BY u.user_id, order_count DESC;

-- Q14: Which restaurant is most budget-friendly by average menu price?
SELECT r.r_name, ROUND(AVG(m.price), 2) AS avg_price
FROM menu m
JOIN restaurants r ON m.r_id = r.r_id
GROUP BY m.r_id, r.r_name
ORDER BY avg_price ASC
LIMIT 1;

-- Q15: How much should each delivery partner be paid based on trips and ratings?
SELECT
    dp.partner_name,
    COUNT(*) AS trip_count,
    ROUND(AVG(o.delivery_rating), 2) AS avg_delivery_rating,
    ROUND((COUNT(*) * 100) + (AVG(o.delivery_rating) * 1000), 2) AS salary
FROM orders o
JOIN delivery_partner dp ON o.partner_id = dp.partner_id
GROUP BY o.partner_id, dp.partner_name
ORDER BY salary DESC;

-- Q16: Which restaurants have the highest average order value?
SELECT
    r.r_name,
    ROUND(AVG(o.amount), 2) AS avg_order_value,
    COUNT(*) AS order_count
FROM orders o
JOIN restaurants r ON o.r_id = r.r_id
GROUP BY o.r_id, r.r_name
ORDER BY avg_order_value DESC;

-- Q17: Does faster delivery time lead to better delivery rating?
-- MySQL does not provide CORR(), so calculate Pearson correlation manually.
SELECT
    (
        COUNT(*) * SUM(delivery_time * delivery_rating)
        - SUM(delivery_time) * SUM(delivery_rating)
    ) / (
        SQRT(COUNT(*) * SUM(delivery_time * delivery_time) - POW(SUM(delivery_time), 2))
        * SQRT(COUNT(*) * SUM(delivery_rating * delivery_rating) - POW(SUM(delivery_rating), 2))
    ) AS delivery_time_rating_corr
FROM orders
WHERE delivery_time IS NOT NULL
  AND delivery_rating IS NOT NULL;

-- Q18: Which month generated the highest revenue?
SELECT
    DATE_FORMAT(o.date, '%Y-%m') AS order_month,
    SUM(o.amount) AS revenue
FROM orders o
GROUP BY order_month
ORDER BY revenue DESC
LIMIT 1;

-- Q19: Which restaurants are strictly vegetarian?
SELECT r.r_name
FROM menu m
JOIN food f ON m.f_id = f.f_id
JOIN restaurants r ON m.r_id = r.r_id
GROUP BY m.r_id, r.r_name
HAVING SUM(CASE WHEN f.type <> 'Veg' THEN 1 ELSE 0 END) = 0;

-- Q20: What is the cheapest, most expensive, and average amount each customer spends per order?
SELECT
    u.name,
    MIN(o.amount) AS min_amount,
    MAX(o.amount) AS max_amount,
    ROUND(AVG(o.amount), 2) AS avg_amount
FROM orders o
JOIN users u ON o.user_id = u.user_id
GROUP BY o.user_id, u.name;
