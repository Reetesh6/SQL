USE sakila

/*1. Get all customers whose first name starts with 'J' 
and who are active.*/

SELECT SCHEMA();
  
SELECT COUNT(*) AS total_customers FROM customer;
SELECT * FROM customer
WHERE first_name LIKE 'J%'
  AND active = 1;
  
  /*2. Find all films where the title contains the word 'ACTION' 
  or the description contains 'WAR'.*/
  
  SELECT * FROM film
  WHERE  title LIKE '%ACTION%'or  description LIke '%WAR%';
  
  /*3. List all customers whose last name is not 'SMITH'
  and whose first name ends with 'a'.*/
  
  SELECT  customer_Id, first_name,last_name FROM customer
  WHERE first_name LIKE '%a' AND  last_name NOT LIKE '%SMITH'
  
/*4. Get all films where the rental rate is greater
 than 3.0 and the replacement cost is not null*/
 
 Describe film
 
SELECT title, rental_rate,replacement_cost from film
  where rental_rate>3.0 and replacement_cost is not null;
 
 
 /* 5. Count how many customers exist in each store
 who have active status = 1.*/
 DESCRIBE customer;
 SELECT store_id, count(*) As number_of_active_cusotmers
 from  customer
 where active = 1
 Group BY store_id;
 
 
/*6. Show distinct film ratings available in the film table.*/

 Select Distinct rating 
 from film;
 
 /*7. Find the number of films for each rental 
 duration where the average length is more than 100 minutes.*/
 
SELECT rental_duration,
COUNT(*) AS number_of_films
FROM film
GROUP BY rental_duration
HAVING AVG(length) > 100;

-- 8.
SELECT 
    DATE(payment_date) AS payment_date,
    SUM(amount) AS total_amount
FROM payment
GROUP BY DATE(payment_date)
HAVING COUNT(*) > 100
ORDER BY payment_date;

-- 9.

Select customer_id,email from customer
where  email  IS NULL or email Like '%.org';

-- 10.
SELECT film_id, rental_rate FROM film
where rating  IN ('PG', 'G')
ORDER BY rental_rate  DESC;

-- 11.
SELECT  length,COUNT(*) AS film_count
FROM film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 5;

-- 12.
 Describe film_actor
 
SELECT  f.title,a.first_name, a.last_name
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id
LIMIT 20;

-- 13
SELECT title,rental_rate,length
FROM film
ORDER BY rental_rate DESC, length DESC
LIMIT 5;

-- 14.
SELECT c.customer_id,c.first_name,c.last_name,
    COUNT(r.rental_id) AS total_rentals
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC;

-- 15.
SELECT f.title
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;








