-- Query 1: Total orders counting?
SELECT COUNT(*) AS total_orders 
FROM food_delivery_data;

--OUTPUT
--11399


-- Query 2: Delivery partner average age and average rating?
SELECT 
    ROUND(AVG(delivery_person_age), 2) AS avg_age,
    ROUND(AVG(delivery_person_rating), 2) AS avg_rating
    FROM food_delivery_data;

--OUTPUT
--Average age=29.52
--Average rating=4.63


-- Query 3: Missing or Null data check ?
SELECT COUNT(*) AS missing_rating_count 
FROM food_delivery_data
WHERE delivery_person_rating IS NULL;

--OUTPUT
--507


-- Query 4: Top 5 performing delivery partners ?
SELECT delivery_person_id, COUNT(*) AS total_orders_done
FROM food_delivery_data
GROUP BY delivery_person_id
ORDER BY total_orders_done DESC
LIMIT 5;


-- OUTPUT
-- COIMBRES01DEL01    24
-- MUMRES11DEL02      24
-- COIMBRES13DEL01    23
-- SURRES07DEL02      23
-- MYSRES01DEL02      23


-- Query 5: Count total orders by city type?
SELECT city, COUNT(*) AS total_orders
FROM food_delivery_data
GROUP BY city
ORDER BY total_orders DESC;

-- OUTPUT
-- Metropolitan    8497
-- Urban           2533
-- [null]           324
-- Semi-Urban        45


-- Query 6: Count total orders and average rating by vehicle type?
SELECT 
    type_of_vehicle,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_person_rating),2) AS avg_rating
FROM food_delivery_data
GROUP BY type_of_vehicle
ORDER BY total_orders DESC;

-- OUTPUT:
-- motorcycle         6609    4.63
-- scooter            3817    4.64
-- electric_scooter    950    4.63
-- bicycle              23    4.33



--Query 7: Calculate fuel bonus for delivery partners based on vehicle type?
WITH vehicle_fuel_bonus AS (
    SELECT 'motorcycle' AS v_type, 15 AS bonus_rs
    UNION ALL SELECT 'scooter', 12
    UNION ALL SELECT 'electric_scooter', 8
    UNION ALL SELECT 'bicycle', 5
)
SELECT 
    f.delivery_person_id,
    f.type_of_vehicle,
    b.bonus_rs
FROM food_delivery_data f
JOIN vehicle_fuel_bonus b ON f.type_of_vehicle = b.v_type;

-- OUTPUT:
-- COIMBRES13DEL01    electric_scooter    8
-- BANGRES15DEL01     motorcycle         15
-- JAPRES09DEL03      motorcycle         15
-- JAPRES07DEL03      scooter            12
-- CHENRES19DEL01     scooter            12
-- GOARES04DEL01      motorcycle         15


-- Query 8: Rank vehicle types within each city type based on total orders?
SELECT 
    city,
    type_of_vehicle,
    COUNT(*) AS total_orders,
    RANK() OVER(PARTITION BY city ORDER BY COUNT(*) DESC) AS vehicle_rank
FROM food_delivery_data
GROUP BY city, type_of_vehicle;


-- OUTPUT:
-- Metropolitan    motorcycle          4986    1
-- Metropolitan    scooter             2781    2
-- Metropolitan    electric_scooter     715    3
-- Metropolitan    bicycle               15    4
-- Semi-Urban      motorcycle            40    1
-- Semi-Urban      scooter                4    2
-- Semi-Urban      electric_scooter       1    3
-- Urban           motorcycle          1404    1
-- Urban           scooter              916    2
-- Urban           electric_scooter     206    3
-- Urban           bicycle                7    4
-- [null]          motorcycle           179    1
-- [null]          scooter              116    2
-- [null]          electric_scooter      28    3
-- [null]          bicycle                1    4






























