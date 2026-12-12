USE Airbnb_Market_Analysis;


---LISTING DATA QUALITY CHECKS

--TOTAL LISTING ROWS
SELECT COUNT (*) AS Total_Rows
FROM Listings;

--DISTINCT LISTING_ID COUNT
SELECT COUNT (DISTINCT Listing_id)
FROM Listings;

 --NULL LISTING_ID COUNT
SELECT COUNT(*) 
FROM Listings
WHERE listing_id IS NULL;

--COLUMN NAMES AND DATA TYPE
SELECT COLUMN_NAME, DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Listings';


--MISSING VALUES (DISTRICT, RESPONSE TIME, RESPONSE RATE, ACCEPTANCE RATE, BEDROOMS, RATING)
SELECT
 COUNT(*) - COUNT(district) AS Missing_District,
 COUNT(*) - COUNT(host_response_time) AS Missing_Response_Time,
 COUNT(*) - COUNT(host_response_rate) AS Missing_Response_Rate,
 COUNT(*) - COUNT(host_acceptance_rate) AS Missing_Acceptance_Rate,
 COUNT(*) - COUNT(bedrooms) AS Missing_Bedrooms,
 COUNT(*) - COUNT(review_scores_rating) AS Missing_Rating
FROM Listings;

--MINIMUM AND MAXIMUM PRICE
SELECT MIN(price) AS Minimum_Price,
       MAX(price) AS Maximum_Price
FROM Listings;


--ZERO-PRICE LISTINGS PER CITY
SELECT city, COUNT(*) AS Zero_Price_Listings
FROM Listings WHERE price = 0 GROUP BY city ORDER BY Zero_Price_Listings DESC;

--TOTAL HOSTS
SELECT COUNT(DISTINCT host_id) AS Total_Hosts FROM Listings;


---REVIEWS DATA QUALITY CHECK

--TOTAL REVIEW ROWS
SELECT COUNT(*) AS Total_Rows
FROM Reviews;

--REVIEW SUMMARY (TOTAL, UNIQUE REVIEW IDS, LISTINGS WITH REVIEWS, UNIQUE REVIEWERS)
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT review_id) AS Unique_Review_IDs,
    COUNT(DISTINCT listing_id) AS Listings_With_Reviews,
    COUNT(DISTINCT reviewer_id) AS Unique_Reviewers
FROM Reviews;


--REPEATED REVIEW IDS: LISTINGS AND RECORDS PER ID
SELECT review_id,
 COUNT(DISTINCT listing_id) AS Number_Of_Listings,
 COUNT(*) AS Number_Of_Records
FROM Reviews
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY Number_Of_Records DESC;

--REPEATED (LISTING_ID, REVIEW_ID) PAIRS
SELECT listing_id, review_id,
 COUNT(*) AS Record_Count
FROM Reviews
GROUP BY listing_id, review_id
HAVING COUNT(*) > 1;

 --NO MATCHING LISTING
SELECT COUNT(*) AS Unmatched_Review_Records
FROM Reviews r
LEFT JOIN dbo.Listings l
 ON r.listing_id = l.listing_id
WHERE l.listing_id IS NULL;

--REVIEW DATE RANGE
SELECT MIN(date) AS First_Review, MAX(date) AS Last_Review FROM Reviews;

--LISTINGS WITHOUT REVIEWS
SELECT COUNT(*) AS Listings_Without_Reviews
FROM Listings l
WHERE NOT EXISTS (SELECT 1 FROM Reviews r WHERE r.listing_id = l.listing_id);


------BUSINESS QUESTIONS

-----QUESTION 1: WHICH CITIES HAVE THE HIGHEST NUMBER OF AIRBNB LISTINGS?
--KPI: Total Listings per city
--Calculation: Count Listings grouped by city
--Business interpretation: Identifies cities with the highest listing concentration

SELECT City,
COUNT(*) AS Total_Listings
FROM Listings
GROUP BY City
ORDER BY Total_Listings DESC;


----QUESTION 2: HOW ARE LISTINGS DISTRIBUTED ACROSS ROOM TYPES?
--KPI: Total Listings per room type
--calculation: Count listings grouped by room type
--Business interpretation:Shows how many listings are offered in each room type

SELECT room_type,
COUNT(*) AS Total_Listings
FROM Listings
GROUP BY room_type
ORDER BY Total_Listings DESC;


----QUESTION 3: WHICH PROPERTY TYPES ARE MOST COMMON?
--KPI: Total Listings per property type
--calculation: Count listings grouped by property type
--Business interpretation: Identifies the property types with the highest numbers of Airbnb listings

SELECT TOP 10 property_type,
COUNT(*) AS Total_listings
FROM Listings
GROUP BY property_type
ORDER BY Total_Listings DESC;


----QUESTION 4: HOW DO ADVERTISED PRICES VARY ACROSS CITIES?
--KPI: Median advertised listing price per city (local currency)
--Calculation: Median of price for each city separately, excluding prices of 0
--Business interpretation: Shows the typical advertised price in each city within its own local currency. Not comparable across cities.

SELECT DISTINCT city,
PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price) OVER (PARTITION BY city) AS Median_Price
FROM Listings
WHERE price > 0;


----QUESTION 5: WHICH NEIGHBOURHOOD OR DISTRICTS HAVE THE LARGEST LISTING CONCENTRATION?
--KPI: Total listings per neighbourhood within each city
--Calculation: Count listings grouped by city and neighbourhood, using records with a neighbourhood
--Business interpretation: Shows where listings are concentrated. District is not used because it is missing for about 87% of listings. 

SELECT TOP 10 city, neighbourhood, COUNT(*) AS Total_Listings
FROM Listings
WHERE neighbourhood IS NOT NULL
GROUP BY city, neighbourhood
ORDER BY Total_Listings DESC;


----QUESTION 6: WHICH LISTINGS HAVE THE HIGHEST AVAILABLE REVIEW SCORES?
--KPI: Listing-level review score, with the number of reviews
--Calculation: Sort listings that have a review score from highest to lowest, then by review count (top 10)
--Business interpretation: Identifies the highest-scored listings. Many listings share a score of 100, so the review count shows how well supported each score is.

SELECT TOP 10 l.listing_id, l.review_scores_rating, COUNT(r.review_id) AS Review_Count
FROM Listings l
JOIN Reviews r ON r.listing_id = l.listing_id
WHERE l.review_scores_rating IS NOT NULL
GROUP BY l.listing_id, l.review_scores_rating
ORDER BY l.review_scores_rating DESC, Review_Count DESC;


----QUESTION 7: HOW MANY REVIEWS ARE RECORDED FOR EACH LISTING?
--KPI: Total reviews per listing
--Calculation: Count review records grouped by listing_id (top 20, highest first)
--Business interpretation: Shows which listings have the most review activity. Listings with no reviews do not appear

SELECT TOP 20 listing_id,
 COUNT(*) AS Total_Reviews
FROM Reviews
GROUP BY listing_id
ORDER BY Total_Reviews DESC;


----QUESTION 8: HOW DOES REVIEW ACTIVITY CHANGE OVER TIME?
--KPI: Total review records per month
--Calculation: Count review records grouped by year and month of the review date
--Business interpretation: Shows how historical review activity rises and falls over time. Review records are not bookings.

SELECT
 YEAR(date) AS Review_Year,
 MONTH(date) AS Review_Month,
COUNT(*) AS Total_Reviews
FROM Reviews
GROUP BY YEAR(date), MONTH(date)
ORDER BY Review_Year, Review_Month;


