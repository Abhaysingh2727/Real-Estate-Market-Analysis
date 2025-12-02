
CREATE DATABASE realestate;
USE realestate;

CREATE TABLE listings (
    id INT,
    city VARCHAR(50),
    area VARCHAR(50),
    rent_price INT,
    sqft INT,
    bhk INT
);

LOAD DATA LOCAL INFILE 'real_estate_data.csv'
INTO TABLE listings
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;

-- Example Queries
SELECT city, AVG(rent_price) AS avg_rent FROM listings GROUP BY city;
SELECT * FROM listings WHERE rent_price BETWEEN 20000 AND 40000;
