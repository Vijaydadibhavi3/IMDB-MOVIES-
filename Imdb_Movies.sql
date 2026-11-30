Use project_movie_database;

select * from directors;

select * from movies;

-- 1.Can you get all data about movies? 

SELECT *
FROM movies;

-- 2.How do you get all data about directors?

SELECT *
FROM directors;

-- 3.Count how many movies are present in IMDB.

SELECT COUNT(*) AS Total_Movies
FROM movies;

-- 4. Find these 3 directors: James Cameron, Luc Besson, John Woo.

SELECT *
FROM directors
WHERE Name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- 5.Find all directors whose names start with S.

SELECT *
FROM directors
WHERE Name LIKE 'S%';

-- 6.Count female directors.

SELECT COUNT(*) AS Total_Female_Directors
FROM directors
WHERE Gender = 1;

-- 7.Find the first 10 female directors.

SELECT Name
FROM directors
WHERE Gender = 1
ORDER BY Name
LIMIT 10;

-- 8.Find the 3 most popular movies.

SELECT
    `Original_title`,
    Popularity
FROM movies
ORDER BY Popularity DESC
LIMIT 3;

-- 9.Find the 3 most bankable movies.

SELECT
    `Original_title`,
    Budget,
    Revenue
FROM movies
ORDER BY Revenue DESC
LIMIT 3;

-- 10.Find the movie with the highest average vote since January 1, 2000.

SELECT
    `Original_title`,
    `vote_average`,
    `release_date`
FROM movies
WHERE `release_date` >= '2000-01-01'
ORDER BY `vote_average` DESC
LIMIT 1;

-- 11.Find movies directed by Brenda Chapman.

SELECT
    m.original_title,
    d.name AS Director_Name
FROM movies m
INNER JOIN directors d
    ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

-- 12.Find the director who made the most movies.

SELECT
    d.name AS Director_Name,
    COUNT(m.id) AS Total_Movies
FROM directors d
INNER JOIN movies m
    ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY Total_Movies DESC
LIMIT 1;

-- 13.Find the most bankable director.

SELECT
    d.name AS Director_Name,
    SUM(m.revenue) AS Total_Revenue
FROM directors d
INNER JOIN movies m
    ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY Total_Revenue DESC
LIMIT 1;





