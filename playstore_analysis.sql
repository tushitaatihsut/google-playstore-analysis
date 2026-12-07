CREATE DATABASE IF NOT EXISTS google_playstore;
USE google_playstore;

-- 1. Overall KPI Summary (Total Apps, Average Rating, Total Reviews)
SELECT 
    COUNT(App) AS total_apps,
    ROUND(AVG(Rating), 2) AS average_rating,
    SUM(Reviews) AS total_reviews,
    COUNT(DISTINCT Category) AS total_categories
FROM playstore_apps;

-- 2. Free vs. Paid App Distribution (Percentage Breakdown)
SELECT 
    Type,
    COUNT(App) AS app_count,
    ROUND(COUNT(App) * 100.0 / (SELECT COUNT(*) FROM playstore_apps), 2) AS percentage
FROM playstore_apps
GROUP BY Type;

-- 3. Top 5 Categories by Installation
SELECT 
    Category,
    SUM(Installs) AS total_installs
FROM playstore_apps
GROUP BY Category
ORDER BY total_installs DESC
LIMIT 5;

-- 4. Top 5 Apps by Total Reviews
SELECT 
    App,
    SUM(Reviews) AS total_reviews
FROM playstore_apps
GROUP BY App
ORDER BY total_reviews DESC
LIMIT 5;

-- 5. Top 5 Android Versions by Installation
SELECT 
    Android_Ver,
    SUM(Installs) AS total_installs
FROM playstore_apps
GROUP BY Android_Ver
ORDER BY total_installs DESC
LIMIT 5;
