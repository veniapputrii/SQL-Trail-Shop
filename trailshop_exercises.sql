
-- ==========================================================
-- SECTION A | SINGLE-TABLE QUERIES
-- ==========================================================

-- 1. List the product ID, product name and price of every product.
select product_id, product_name, price from product;

-- 2. Display every row and column of the sales_order table.
select * from sales_order;

-- 3. List the first and last names of customers whose credit limit
--    is at least $1,000.
select first_name, last_name from customer
where credit_limit = 1000;

-- 4. Find the order IDs of orders placed by customer 101
--    on 2026-10-05.
select order_id from sales_order
where customer_id = '101'
and order_date = '2026-10-05'; 

-- 5. Display the ID and full name (two separate name columns)
--    of customers represented by salesperson 10 or 20.
select customer_id, concat(first_name, ' ', last_name) as full_name
from customer
where rep_id in (10,20);

-- 6. List product IDs and names of products that are not clothing.
select product_id, product_name
from product
where category != 'CLOTH';

-- 7. List product IDs, names and stock quantities for products with
--    10 to 30 units in stock, inclusive. Write two different queries.
--1st query
select product_id, product_name, stock_quantity
from product
where stock_quantity between 10 and 30;
--2nd query
select product_id, product_name, stock_quantity
from product
where stock_quantity >=10 
and description <=30;

-- 8. List all camping products with their ID, name and current
--    retail stock value (stock quantity times catalogue price).
--    Name the calculated column stock_value.
select product_id, product_name, (stock_quantity*price) as stock_value
from product;

-- 9. Find the ID, name and retail stock value of products whose
--    retail stock value is at least $1,500.
select product_id, product_name, (stock_quantity * price) as stock_value
from product
where stock_value >= 1500;

-- 10. List the ID, name and category of products in the BAG or GEAR
--     category. Use the IN operator.
select product_id, product_name, category
from product
where category in ('BAG', 'GEAR');

-- 11. Find customer IDs and names of customers whose first name
--     starts with S.
select customer_id, first_name 
from customer
where first_name like 'S%';


-- 12. Display all product data, sorted alphabetically by product name.
select *
from product
order by product_name asc;

-- 13. Display all product data, sorted by location and, within each
--     location, by price from highest to lowest.
select *
from product
order by price desc, location desc;

-- 14. How many customers owe more than their credit limit?
select count(*)
from customer
where balance < credit_limit ;

-- 15. Calculate the total balance of customers represented by
--     salesperson 15 who owe less than their credit limit.
select sum(balance) as total_balance
from customer
where rep_id = 15
and balance < credit_limit;

-- 16. List product IDs, names and stock quantities of products
--     with more units in stock than the average across all products.
select product_id, product_name, stock_quantity, avg(stock_quantity )
from product
having stock_quantity > avg(stock_quantity ) ;

-- 17. Find the lowest and highest catalogue price.
select min(price), max(price)
from product;

-- 18. List the ID, name and price of every product that has the
--     lowest catalogue price. Include all ties.
select product_id, product_name, price
from product
order by price asc
limit 2;

-- 19. For each assigned salesperson ID, calculate the total balance
--     of their customers. Exclude customers without a salesperson.
--     Sort by salesperson ID.

select rep_id, sum(balance) as total_balance
from customer
where rep_id is not NULL 
group by rep_id
order by rep_id;

-- 20. Repeat question 19, but only display salesperson IDs for which
--     the total customer balance exceeds $1,000.
select rep_id, sum(balance) as total_balance
from customer
where rep_id is not NULL 
group by rep_id
having total_balance  > 1000
order by rep_id;

-- 21. Find product IDs and names whose description is unknown.
select product_id, product_name
from product
where description is null;

-- 22. List product IDs and descriptions of products in the BAG or
--     CAMP category whose description contains the word 'Small'.
select product_id, description
from product
where category in ('BAG', 'CAMP')
and description like '%Small%';

-- 23. List all product IDs, names and proposed prices after a 15%
--     discount. Round the new prices to two decimal places and
--     call the calculated column discounted_price.
--     Do not change any stored prices.


-- 24. How many different storage locations are currently used?


-- 25. For each category, display the category, number of products
--     and average catalogue price (rounded to two decimal places).
--     Sort by average price descending.



-- ==========================================================
-- SECTION B | MULTIPLE-TABLE QUERIES
-- ==========================================================

-- 26. Display each customer with an assigned salesperson:
--     customer ID, customer first and last names, and salesperson
--     first and last names.


-- 27. List order ID, order date and customer first and last names
--     for all orders placed in October 2026.


-- 28. Display each order line from order 1002 with order ID,
--     product name, quantity, actual unit price and line revenue.


-- 29. List order IDs and customer names for orders containing
--     product P04. Display each qualifying order once.


-- 30. Find IDs and names of customers who purchased product P08.
--     Write two different queries: one using IN and one using EXISTS.
--     Display each customer once.


-- 31. Find customer IDs and names of customers who have never
--     placed an order.


-- 32. Find IDs and names of products that have never been ordered.
--     Write two different queries.


-- 33. List IDs and names of every salesperson, together with the
--     number of customers assigned to them, including salespeople
--     with no customers (show zero for those salespeople).


-- 34. List all customers and their salesperson names. Include
--     customers without an assigned salesperson.


-- 35. Find every unique pair of different customers living in the
--     same city. Show city, both customer IDs and both names.
--     Do not pair a customer with themselves or repeat a reversed pair.


-- 36. List the distinct cities where either a customer or a
--     salesperson lives.


-- 37. List the distinct cities where both at least one customer
--     and at least one salesperson live.


-- 38. List the distinct cities where salespeople live but
--     no customers live.


-- 39. List all possible customer and salesperson combinations,
--     showing both IDs, regardless of the actual assignment.


-- 40. Find IDs and names of products whose catalogue price is
--     higher than at least one CAMP product's catalogue price.
--     SQLite does not support the ANY keyword; use an equivalent
--     approach. Include camping products if they qualify.


-- 41. Find IDs and names of products whose catalogue price is
--     lower than every CAMP product's catalogue price.
--     SQLite does not support the ALL keyword; use an equivalent
--     approach.


-- 42. For each order, calculate total order revenue. Show order ID
--     and total revenue rounded to two decimal places.
--     Sort from highest to lowest revenue.


-- 43. For each customer who has placed an order, display customer
--     ID, first and last names, and total revenue from their orders.
--     Only include customers with total revenue above $200.


-- 44. Find product IDs and names for products purchased by customers
--     represented by salesperson 10. Display each product once.
--     Solve this using nested subqueries (no JOIN).


-- 45. Find the total number of units sold per category, showing
--     every category that has sales. Sort by units sold descending.



-- ==========================================================
-- SECTION C | MODIFYING DATA
-- ==========================================================
-- Run these tasks IN ORDER using practice_customer only.
-- If starting over, drop practice_customer before question 46.
-- For rollback/commit exercises, use DBeaver manual commit mode
-- OR execute BEGIN and COMMIT/ROLLBACK in SQLite auto-commit mode.
-- Do not combine both transaction-control methods.

-- 46. Create a table named practice_customer containing all columns
--     and rows of customer with credit_limit equal to $500.
--     Use one statement based on the existing customer table.


-- 47. Add all customers with credit_limit equal to $750 to the
--     practice_customer table using one statement that selects
--     records from customer.


-- 48. Insert the following new customer into practice_customer:
--     ID 901, Mia, Roberts, Budapest, unknown email,
--     balance 50, credit limit 500, salesperson ID 10.


-- 49. Change customer 901's balance to $120.50.


-- 50. Change the credit limit to $700 for customers represented by
--     salesperson 25 whose credit limit is $500 and balance is
--     greater than $50.


-- 51. Set the email of customer 901 to 'mia@example.com'.


-- 52. Set customer 901's email back to NULL.


-- 53. Add a new TEXT column called phone to practice_customer.


-- 54. Set the phone of customer 901 to '555-0191'.


-- 55. Delete all rows from practice_customer whose balance is zero.


-- 56. Commit earlier modifications if needed for your chosen
--     transaction method. Start a transaction, change customer 901's
--     balance to $999, and verify the change with a SELECT.
--     Roll back the change and confirm the earlier balance is restored.


-- 57. Start a new transaction, change customer 901's balance
--     to $150, and commit. Verify the change is permanent.


-- 58. Drop the practice_customer table. Verify that the original
--     customer table still exists and is unchanged.


-- END OF PRACTICE
