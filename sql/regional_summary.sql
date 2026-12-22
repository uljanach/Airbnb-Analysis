-- Select the region and accommodation type
SELECT
    region_parent_parent_name AS region,
    room_type,

    -- Count the listings in each group
    COUNT(*) AS listing_count,

    -- Calculate the average price rounded to 2 decimal places
    ROUND(AVG(price), 2) AS mean_price,

    -- Find the lowest and highest prices in each group
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price

-- Use the listings table
FROM listings

-- Group listings by region and accommodation type
GROUP BY region_parent_parent_name, room_type

-- Exclude groups with fewer than 30 listings
HAVING COUNT(*) >= 30

-- Sort the results by region and accommodation type
ORDER BY region, room_type;