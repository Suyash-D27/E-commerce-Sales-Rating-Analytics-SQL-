-- Impute missing customer age using mean age
SELECT
    customer_id,
    first_name,
    last_name,
    gender,
    COALESCE(
        age,
        (SELECT ROUND(AVG(age)) FROM customers WHERE age IS NOT NULL)
    ) AS age_imputed
FROM customers;
