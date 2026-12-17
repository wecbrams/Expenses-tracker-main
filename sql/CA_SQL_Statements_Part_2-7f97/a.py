"""
1) Add the lesson and activity details.
   a) Mention the lesson as "SQL Statements Part 2".
   b) Mention the activity name as "Movie Database Explorer".
   c) Mention the grade level.

2) Import the required libraries.
   a) Import `sqlite3` to create and manage the movie database.
   b) Import `pandas` as `pd` to display SQL query results as tables.

3) Create and connect to the database.
   a) Create a database file named `movies.db`.
   b) Create a cursor to run SQL commands.

4) Build the movie database tables.
   a) Remove old tables using `DROP TABLE IF EXISTS`.
   b) Create the `Movie` table for movie details.
   c) Create the `Actor` table for actor details.
   d) Create the `Movie_Actor` table to connect movies and actors.
   e) Insert sample movie, actor, and movie-actor data.
   f) Use `commit()` to save the changes.

5) Find unique values using `DISTINCT`.
   a) Display all unique movie genres.
   b) Display all unique actor countries.
   c) Use `DISTINCT` to remove repeated values.

6) Sort results using `ORDER BY`.
   a) Sort movies by rating from highest to lowest using `DESC`.
   b) Sort movies by year from oldest to newest.
   c) Sort actors by birth year from youngest to oldest.

7) Count and total values.
   a) Use `COUNT()` to find the number of Action movies.
   b) Use `SUM()` to find the total duration of Animation movies.
   c) Use `WHERE` to filter the required rows.

8) Find averages using `AVG()`.
   a) Find the average rating of all movies.
   b) Find the average duration of Action movies.
   c) Use `WHERE` to calculate an average for selected rows.

9) Group results using `GROUP BY`.
   a) Count the number of movies in each genre.
   b) Find the average rating for each genre.
   c) Sort genre ratings from highest to lowest.

10) Close the database connection.
   a) Use `conn.close()` after completing all SQL queries.
"""