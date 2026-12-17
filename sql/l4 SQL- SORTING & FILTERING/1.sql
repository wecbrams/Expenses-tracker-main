CREATE TABLE IF NOT EXISTS book(
book_id INTEGER PRIMARY KEY,
title TEXT NOT NULL,
genre TEXT NOT NULL,
rating real NOT NULL,
pages INTEGER NOT NULL,
pub_year INTEGER NOT NULL
);
INSERT INTO book VALUES
(1, 'Dragon Quest', 'Fantasy', 9.2, 312, 2021),
(2, 'Code Wizards', 'Sci-Fi', 8.5, 280, 2020),
(3, 'Ocean Deep', 'Adventure', 7.8, 195, 2022),
(4, 'Star Rangers', 'Sci-Fi', 9.5, 340, 2019),
(5, 'Forest Secrets', 'Fantasy', 8.1, 228, 2023),
(6, 'Robot City', 'Sci-Fi', 7.2, 260, 2021),
(7, 'Time Jumpers', 'Adventure', 8.9, 175, 2022),
(8, 'Magic Academy', 'Fantasy', 9.0, 398, 2020),
(9, 'Lost Kingdom', 'Fantasy', 7.5, 290, 2018),
(10, 'Galaxy Wars', 'Sci-Fi', 9.1, 420, 2023),
(11, 'Hidden Treasure', 'Adventure', 8.3, 210, 2019),
(12, 'The Last Planet', 'Sci-Fi', 8.8, 350, 2022),
(13, 'Mystic River', 'Fantasy', 9.4, 310, 2024),
(14, 'Desert Storm', 'Adventure', 7.6, 240, 2020),
(15, 'Future World', 'Sci-Fi', 8.0, 300, 2024),
(16, 'Shadow Hunters', 'Fantasy', 8.7, 380, 2021),
(17, 'Mountain Escape', 'Adventure', 9.3, 190, 2023),
(18, 'Cyber Dreams', 'Sci-Fi', 7.9, 275, 2018),
(19, 'Enchanted Forest', 'Fantasy', 8.6, 330, 2022),
(20, 'Island Mystery', 'Adventure', 8.4, 220, 2024);
SELECT * FROM book;

SELECT title, rating from book
order by rating ASC;
SELECT title, rating from book
order by rating DESC;

SELECT title, rating from book
order by title ASC;
SELECT title, rating from book
order by title DESC;

-- Sort by genre A–Z, then highest rating first within each genre
SELECT title, genre, rating FROM book ORDER BY genre ASC, rating DESC;

-- ---- PART 3: LIMIT ----
-- Top 3 highest-rated books
SELECT title, rating FROM book ORDER BY rating DESC LIMIT 3;

-- 5 oldest books by publication year
SELECT title, pub_year FROM book ORDER BY pub_year ASC LIMIT 5;

-- ---- PART 4: GROUP BY ----
-- How many books are in each genre?
SELECT genre, COUNT(*) AS book_count FROM book GROUP BY genre;

-- Total pages and average rating per genre
SELECT genre, SUM(pages) AS total_pages, AVG(rating) AS avg_rating
FROM book
GROUP BY genre;

-- ---- PART 5: HAVING ----
-- Genres that have more than 2 books
SELECT genre, COUNT(*) AS book_count
FROM book
GROUP BY genre
HAVING COUNT(*) > 2;

-- Genres where the average rating is at least 8.5
SELECT genre, AVG(rating) AS avg_rating
FROM book
GROUP BY genre
HAVING AVG(rating) >= 8.5;