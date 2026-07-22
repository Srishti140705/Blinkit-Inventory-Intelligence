-- ===========================================================
-- Query 1
-- Business Question:
-- Which product categories generate the highest total sales?
-- SQL Concepts:
-- GROUP BY, SUM, ORDER BY
-- ===========================================================

SELECT
    item_type,
    ROUND(SUM(sales), 2) AS total_sales
FROM blinkit_data
GROUP BY item_type
ORDER BY total_sales DESC;

-- ===========================================================
-- Query 2
-- Business Question:
-- Which outlets generate the highest total sales?
-- SQL Concepts:
-- GROUP BY, SUM, ORDER BY
-- ===========================================================

SELECT
    outlet_identifier,
    ROUND(SUM(sales), 2) AS total_sales
FROM blinkit_data
GROUP BY outlet_identifier
ORDER BY total_sales DESC;

-- ===========================================================
-- Query 3
-- Business Question:
-- Which outlet types generate the highest total sales?
-- SQL Concepts:
-- GROUP BY, SUM, ORDER BY
-- ===========================================================

SELECT
    outlet_type,
    ROUND(SUM(sales), 2) AS total_sales
FROM blinkit_data
GROUP BY outlet_type
ORDER BY total_sales DESC;

-- ===========================================================
-- Query 4
-- Business Question:
-- Which outlet sizes contribute the highest total sales?
-- SQL Concepts:
-- GROUP BY, SUM, ORDER BY
-- ===========================================================

SELECT
    outlet_size,
    ROUND(SUM(sales),2) AS total_sales
FROM blinkit_data
GROUP BY outlet_size
ORDER BY total_sales DESC;


-- ===========================================================
-- Query 5
-- Business Question:
-- Which outlet locations generate the highest total sales?
-- SQL Concepts:
-- GROUP BY, SUM, ORDER BY
-- ===========================================================

SELECT
    outlet_location_type,
    ROUND(SUM(sales),2) AS total_sales
FROM blinkit_data
GROUP BY outlet_location_type
ORDER BY total_sales DESC;


-- ===========================================================
-- Query 6
-- Business Question:
-- Which fat content category generates the highest total sales?
-- SQL Concepts:
-- GROUP BY, SUM, ORDER BY
-- ===========================================================

SELECT
    item_fat_content,
    ROUND(SUM(sales),2) AS total_sales
FROM blinkit_data
GROUP BY item_fat_content
ORDER BY total_sales DESC;


-- ===========================================================
-- Query 7
-- Business Question:
-- Which product categories generate the highest average sales?
-- SQL Concepts:
-- GROUP BY, AVG, ORDER BY
-- ===========================================================

SELECT
    item_type,
    ROUND(AVG(sales),2) AS average_sales
FROM blinkit_data
GROUP BY item_type
ORDER BY average_sales DESC;


-- ===========================================================
-- Query 8
-- Business Question:
-- Which products have the highest visibility in stores?
-- SQL Concepts:
-- ORDER BY, LIMIT
-- ===========================================================

SELECT
    item_identifier,
    item_type,
    item_visibility
FROM blinkit_data
ORDER BY item_visibility DESC
LIMIT 10;


-- ===========================================================
-- Query 9
-- Business Question:
-- Which products have the highest customer ratings?
-- SQL Concepts:
-- ORDER BY, LIMIT
-- ===========================================================

SELECT
    item_identifier,
    item_type,
    rating
FROM blinkit_data
ORDER BY rating DESC
LIMIT 10;

-- ===========================================================
-- Query 10
-- Business Question:
-- Which individual products generated the highest sales?
-- SQL Concepts:
-- ORDER BY, LIMIT
-- ===========================================================

SELECT
    item_identifier,
    item_type,
    sales
FROM blinkit_data
ORDER BY sales DESC
LIMIT 10;

-- ===========================================================
-- Query 11
-- Business Question:
-- Which outlet has the highest average customer rating?
-- SQL Concepts:
-- GROUP BY, AVG, ORDER BY
-- ===========================================================

SELECT
    outlet_identifier,
    ROUND(AVG(rating),2) AS average_rating
FROM blinkit_data
GROUP BY outlet_identifier
ORDER BY average_rating DESC;


-- ===========================================================
-- Query 12
-- Business Question:
-- Which product categories have the highest average customer rating?
-- SQL Concepts:
-- GROUP BY, AVG, ORDER BY
-- ===========================================================

SELECT
    item_type,
    ROUND(AVG(rating),2) AS average_rating
FROM blinkit_data
GROUP BY item_type
ORDER BY average_rating DESC;


-- ===========================================================
-- Query 13
-- Business Question:
-- How many products are available in each product category?
-- SQL Concepts:
-- GROUP BY, COUNT
-- ===========================================================

SELECT
    item_type,
    COUNT(*) AS total_products
FROM blinkit_data
GROUP BY item_type
ORDER BY total_products DESC;


-- ===========================================================
-- Query 14
-- Business Question:
-- How many outlets exist in each location tier?
-- SQL Concepts:
-- GROUP BY, COUNT(DISTINCT)
-- ===========================================================

SELECT
    outlet_location_type,
    COUNT(DISTINCT outlet_identifier) AS total_outlets
FROM blinkit_data
GROUP BY outlet_location_type
ORDER BY total_outlets DESC;


-- ===========================================================
-- Query 15
-- Business Question:
-- How many outlets exist for each outlet type?
-- SQL Concepts:
-- GROUP BY, COUNT(DISTINCT)
-- ===========================================================

SELECT
    outlet_type,
    COUNT(DISTINCT outlet_identifier) AS total_outlets
FROM blinkit_data
GROUP BY outlet_type
ORDER BY total_outlets DESC;


-- ===========================================================
-- Query 16
-- Business Question:
-- What is the average sales generated by each outlet?
-- SQL Concepts:
-- GROUP BY, AVG
-- ===========================================================

SELECT
    outlet_identifier,
    ROUND(AVG(sales),2) AS average_sales
FROM blinkit_data
GROUP BY outlet_identifier
ORDER BY average_sales DESC;


-- ===========================================================
-- Query 17
-- Business Question:
-- Which outlet establishment years generated the highest total sales?
-- SQL Concepts:
-- GROUP BY, SUM
-- ===========================================================

SELECT
    outlet_establishment_year,
    ROUND(SUM(sales),2) AS total_sales
FROM blinkit_data
GROUP BY outlet_establishment_year
ORDER BY total_sales DESC;


-- ===========================================================
-- Query 18
-- Business Question:
-- Which outlet establishment years have the highest average customer ratings?
-- SQL Concepts:
-- GROUP BY, AVG
-- ===========================================================

SELECT
    outlet_establishment_year,
    ROUND(AVG(rating),2) AS average_rating
FROM blinkit_data
GROUP BY outlet_establishment_year
ORDER BY average_rating DESC;


-- ===========================================================
-- Query 19
-- Business Question:
-- Which outlet types have the highest average customer ratings?
-- SQL Concepts:
-- GROUP BY, AVG
-- ===========================================================

SELECT
    outlet_type,
    ROUND(AVG(rating),2) AS average_rating
FROM blinkit_data
GROUP BY outlet_type
ORDER BY average_rating DESC;


-- ===========================================================
-- Query 20
-- Business Question:
-- Which product categories have the highest average item visibility?
-- SQL Concepts:
-- GROUP BY, AVG
-- ===========================================================

SELECT
    item_type,
    ROUND(AVG(item_visibility),4) AS average_visibility
FROM blinkit_data
GROUP BY item_type
ORDER BY average_visibility DESC;

-- ===========================================================
-- Query 21
-- ===========================================================

SELECT
    outlet_size,
    ROUND(AVG(rating),2) AS average_rating
FROM blinkit_data
GROUP BY outlet_size
ORDER BY average_rating DESC;


-- ===========================================================
-- Query 22
-- ===========================================================

SELECT
    outlet_location_type,
    ROUND(AVG(rating),2) AS average_rating
FROM blinkit_data
GROUP BY outlet_location_type
ORDER BY average_rating DESC;


-- ===========================================================
-- Query 23
-- ===========================================================

SELECT
    outlet_size,
    ROUND(AVG(sales),2) AS average_sales
FROM blinkit_data
GROUP BY outlet_size
ORDER BY average_sales DESC;


-- ===========================================================
-- Query 24
-- ===========================================================

SELECT
    outlet_location_type,
    ROUND(AVG(sales),2) AS average_sales
FROM blinkit_data
GROUP BY outlet_location_type
ORDER BY average_sales DESC;


-- ===========================================================
-- Query 25
-- ===========================================================

SELECT
    outlet_type,
    ROUND(AVG(item_visibility),4) AS average_visibility
FROM blinkit_data
GROUP BY outlet_type
ORDER BY average_visibility DESC;


-- ===========================================================
-- Query 26
-- ===========================================================

SELECT
    outlet_establishment_year,
    ROUND(AVG(item_visibility),4) AS average_visibility
FROM blinkit_data
GROUP BY outlet_establishment_year
ORDER BY average_visibility DESC;


-- ===========================================================
-- Query 27
-- ===========================================================

SELECT
    item_type,
    COUNT(DISTINCT outlet_identifier) AS outlets_available
FROM blinkit_data
GROUP BY item_type
ORDER BY outlets_available DESC;


-- ===========================================================
-- Query 28
-- ===========================================================

SELECT
    item_identifier,
    COUNT(DISTINCT outlet_identifier) AS outlet_count
FROM blinkit_data
GROUP BY item_identifier
ORDER BY outlet_count DESC
LIMIT 10;


-- ===========================================================
-- Query 29
-- ===========================================================

SELECT
    outlet_type,
    ROUND(SUM(sales),2) AS total_sales
FROM blinkit_data
GROUP BY outlet_type
ORDER BY total_sales DESC;


-- ===========================================================
-- Query 30
-- ===========================================================

SELECT
    outlet_identifier,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(AVG(rating),2) AS average_rating
FROM blinkit_data
GROUP BY outlet_identifier
ORDER BY total_sales DESC, average_rating DESC;