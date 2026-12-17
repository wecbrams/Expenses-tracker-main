
-- =====================================================
-- PROJECT: RESTAURANT MANAGEMENT AND ANALYSIS SYSTEM
-- =====================================================

-- STEP 1: CREATE DATABASE
-- SQLite does not require CREATE DATABASE.
-- The database can be created by opening a new database file.

-- STEP 2: CREATE RESTAURANT TABLE

CREATE TABLE IF NOT EXISTS Restaurant (
    restaurant_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    neighborhood TEXT NOT NULL,
    cuisine TEXT NOT NULL,
    review REAL,
    price TEXT,
    health TEXT
);

-- STEP 3: INSERT RESTAURANT DATA

INSERT INTO Restaurant(name, neighborhood, cuisine, review, price, health)
VALUES
('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),
('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
('Pocha', 'Midtown', 'Pizza', 4.0, '$$$', 'B'),
('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),
('Minca', 'Downtown', 'American', 4.6, '$$$', ''),
('Marea', 'Chinatown', 'Chinese', 3.0, '$$', ''),
('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),
('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$', 'A'),
('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');

-- STEP 4: DISPLAY ALL RESTAURANTS
SELECT * FROM Restaurant;
-- STEP 5: FIND ALL UNIQUE NEIGHBORHOODS
SELECT DISTINCT neighborhood FROM Restaurant;
-- STEP 6: FIND ALL UNIQUE CUISINE TYPES
SELECT DISTINCT cuisine FROM Restaurant;
-- STEP 7: FIND CHINESE RESTAURANTS
SELECT * FROM Restaurant
WHERE cuisine = 'Chinese';
-- STEP 8: FIND RESTAURANTS WITH REVIEWS
-- OF 4.0 OR HIGHER
SELECT * FROM Restaurant
WHERE review >= 4.0;
-- STEP 9: FIND ITALIAN RESTAURANTS
-- WITH PRICE RANGES OF $$ OR $$$

SELECT * FROM Restaurant
WHERE cuisine = 'Italian'
AND price IN ('$$', '$$$');
-- STEP 10: FIND RESTAURANTS
-- WITH EXACTLY THREE DOLLAR SIGNS
SELECT * FROM Restaurant
WHERE price = '$$$';

-- STEP 11: FIND RESTAURANTS
-- WHOSE NAMES CONTAIN "CANDY"

SELECT * FROM Restaurant
WHERE name LIKE '%Candy%';
-- STEP 12: FIND RESTAURANTS
-- IN SELECTED NEIGHBORHOODS
SELECT * FROM Restaurant
WHERE neighborhood IN ('Midtown','Downtown','Chinatown');
-- STEP 13: FIND RESTAURANTS
-- WITH PENDING HEALTH GRADES
SELECT * FROM Restaurant
WHERE health = ''
OR health IS NULL;
-- STEP 14: FIND THE TOP FOUR RESTAURANTS
-- BASED ON CUSTOMER REVIEWS
SELECT * FROM Restaurant
ORDER BY review DESC
LIMIT 4;
-- STEP 15: COUNT TOTAL RESTAURANTS
SELECT COUNT(*) AS total_restaurants
FROM Restaurant;
-- STEP 16: CALCULATE THE AVERAGE REVIEW
SELECT ROUND(AVG(review), 2) AS average_review
FROM Restaurant;
-- STEP 17: COUNT RESTAURANTS BY CUISINE
SELECT cuisine, COUNT(*) AS total FROM Restaurant
GROUP BY cuisine
ORDER BY total DESC;
-- STEP 18: COUNT RESTAURANTS BY NEIGHBORHOOD
SELECT neighborhood, COUNT(*) AS total FROM Restaurant
GROUP BY neighborhood
ORDER BY total DESC;
-- STEP 19: FIND THE HIGHEST-RATED RESTAURANT
SELECT name, cuisine, neighborhood, review
FROM Restaurant
ORDER BY review DESC
LIMIT 1;
-- STEP 20: FIND RESTAURANTS WITH HEALTH GRADE A
SELECT * FROM Restaurant
WHERE health = 'A';
-- STEP 21: DISPLAY RESTAURANTS
-- FROM MOST EXPENSIVE TO LEAST EXPENSIVE
SELECT * FROM Restaurant
ORDER BY
    CASE price
        WHEN '$' THEN 1
        WHEN '$$' THEN 2
        WHEN '$$$' THEN 3
        WHEN '$$$$' THEN 4
    END DESC;
-- STEP 22: FINAL RESTAURANT SUMMARY
SELECT
    COUNT(*) AS total_restaurants,
    COUNT(DISTINCT neighborhood) AS total_neighborhoods,
    COUNT(DISTINCT cuisine) AS total_cuisines,
    ROUND(AVG(review), 2) AS average_review,
    MAX(review) AS highest_review,
    MIN(review) AS lowest_review
FROM Restaurant;

-- =====================================================
-- END OF RESTAURANT MANAGEMENT PROJECT
-- =====================================================
