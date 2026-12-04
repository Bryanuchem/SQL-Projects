-- Sakila Rental Operations

USE sakila;

-- 1. What rental volume and payments are attributable to each inventory store?
WITH payments_by_rental AS (
    SELECT rental_id, SUM(amount) AS paid
    FROM payment WHERE rental_id IS NOT NULL GROUP BY rental_id
)
SELECT i.store_id, COUNT(*) AS rentals, ROUND(SUM(COALESCE(p.paid, 0)), 2) AS payments
FROM rental r JOIN inventory i ON i.inventory_id = r.inventory_id
LEFT JOIN payments_by_rental p ON p.rental_id = r.rental_id
GROUP BY i.store_id ORDER BY rentals DESC;

-- 2. Which film categories have the most rentals?
SELECT c.name AS category, COUNT(*) AS rentals
FROM rental r JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film_category fc ON fc.film_id = i.film_id
JOIN category c ON c.category_id = fc.category_id
GROUP BY c.name ORDER BY rentals DESC, category;

-- 3. How many customers rented more than once?
WITH customer_rentals AS (
    SELECT customer_id, COUNT(*) AS rentals FROM rental GROUP BY customer_id
)
SELECT COUNT(*) AS renting_customers,
       SUM(CASE WHEN rentals > 1 THEN 1 ELSE 0 END) AS repeat_customers
FROM customer_rentals;

-- 4. How do customers rank on recency, frequency, and monetary value?
WITH cutoff AS (
    SELECT DATE(MAX(rental_date)) AS as_of_date FROM rental
), activity AS (
    SELECT customer_id, MAX(rental_date) AS last_rental, COUNT(*) AS frequency
    FROM rental GROUP BY customer_id
), spending AS (
    SELECT customer_id, SUM(amount) AS monetary FROM payment GROUP BY customer_id
), rfm AS (
    SELECT a.customer_id, DATEDIFF(c.as_of_date, DATE(a.last_rental)) AS recency_days,
           a.frequency, COALESCE(s.monetary, 0) AS monetary
    FROM activity a CROSS JOIN cutoff c LEFT JOIN spending s ON s.customer_id = a.customer_id
)
SELECT *, DENSE_RANK() OVER (ORDER BY monetary DESC) AS spend_rank
FROM rfm ORDER BY spend_rank, customer_id;
