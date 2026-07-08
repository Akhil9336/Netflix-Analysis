USE netflix;
 Select * From netflix_data Limit 10;
 DESC netflix_data;
 
-- 1.  What is  total  number of Movies and TV Shows on netflix ?
SELECT type,
COUNT(*) AS total_count
FROM netflix_data
GROUP BY type;

-- 2. Which  country has produced the most content (Movies + TV Shows) on Netflix ? List the top 5 countries..
SELECT country,
COUNT(*) AS total_content
FROM netflix_data
GROUP BY  country
ORDER BY total_content DESC
LIMIT 5;

SELECT country,
COUNT(*) AS total_movies
FROM netflix_data
WHERE type = 'Movie'
GROUP BY  country
ORDER BY total_movies DESC
LIMIT 5;


SELECT country,
 Count(*) AS TV_Shows
 FROM netflix_data
 Where type = 'TV Show'
 GROUP BY country
 ORDER BY TV_Shows DESC
 LIMIT 5;
 
--  3. Retrieve a list of all movies and TV Shows released in year 2020 ?
 
 SELECT title, 
 type
 FROM netflix_data
 WHERE release_year = 2020
 LIMIT 10;
 
 SELECT COUNT(*) AS total_content
 FROM netflix_data
 WHERE release_year = 2020;
 
--  4. What are the titles os all movies directed by 'Kirsten Jo
SELECT title
FROM netflix_data
WHERE type = 'Movie' AND director = 'Kirsten Johnson';

-- 5. Which content rating is the most common on Netflix?  (Count of titles by rating).

SELECT rating, 
COUNT(*) AS Rating_Count
FROM netflix_data
GROUP BY rating
ORDER BY Rating_Count DESC;

-- 6. Find the list of all 'TV Shows' that have 5 or more Seasons.
SELECT title , duration
From netflix_data
WHERE type = 'TV Show' AND
CAST(SUBSTRING_INDEX(duration,' ', 1) AS UNSIGNED) >= 5;

SELECT COUNT(*) AS total_titles
From netflix_data
WHERE type = 'TV Show' AND
CAST(SUBSTRING_INDEX(duration,' ', 1) AS UNSIGNED) >= 5;

-- 7. List all the movies produced in 'India' that belong to the 'Comedies' category.

SELECT title , listed_in
FROM netflix_data
WHERE type ='Movie' AND country = 'India' AND listed_in LIKE  '%Comedies%';
 
--  8. How many shows/movies were released each year ? Sort the results in descending order of the release year.

 SELECT  release_year, 
 COUNT(*) AS total_releases
 FROM netflix_data
 GROUP BY release_year
 ORDER BY release_year DESC;
 
--  9. Who are the top 5 directors with the highest no. of directed movies ?
 SELECT director,
 COUNT(*) AS total_movies
 FROM netflix_data
 WHERE type ='Movie' AND director != ''
 GROUP BY director
 ORDER BY total_movies DESC
 LIMIT 5;
 
--  10. In which year did Netflix add the highest amount of content to its platform
 
 SELECT RIGHT(date_added, 4) AS year_added,
 COUNT(*) AS total_content
  FROM netflix_data
 GROUP BY RIGHT(date_added , 4)
 ORDER BY total_content DESC
 LIMIT 1;
 
--  11. Which are the 5 oldest movies released in India on Netfli x

SELECT title, release_year
FROM netflix_data
WHERE type = 'Movie' AND country = 'India'
order by release_year ASC
LIMIT 5;

--  12. Find the title of all movies listed as 'Documentaries' that were released after year 2015.

 SELECT title, release_year, listed_in
 FROM netflix_data
 WHERE type = 'Movie' AND listed_in Like '%Documentaries%'
 AND release_year = 2015;

 
--  13. Which movie has the longest duration in minutes on Netflix?

SELECT title,
	CAST(SUBSTRING_INDEX(duration,' ' ,1) AS UNSIGNED) AS duration_minutes
    FROM  netflix_data
    WHERE type = 'Movie'
    ORDER BY duration_minutes DESC
    LIMIT 1;
  
-- 14. Identify the release years in which more than 50 movies from India were released ?  

SELECT release_year,
COUNT(*) AS total_movies
FROM netflix_data
WHERE type ='Movie' AND country = 'India'
GROUP BY release_year
HAVING total_movies > 50
ORDER BY release_year DESC;
 

