-- WORKSHOP WEEK 10 

--Q1

SELECT
    drone_id,
    dt_carry_kg,
    drone_cost_hr
FROM
         drone.drone_type
    NATURAL JOIN drone.drone
ORDER BY
    drone_id;

-- Q2 

SELECT
    drone_id,
    CASE
        WHEN dt_carry_kg = 0  THEN
            'No load'
        WHEN dt_carry_kg < 4  THEN
            'Light Loads'
        -- when dt_carry_kg > 4 then 'Heavy Loads'
        ELSE
            'Heavy Loads'
    END AS carryingcapacity,
    drone_cost_hr
FROM
         drone.drone_type
    NATURAL JOIN drone.drone
ORDER BY
    drone_id;

-- Q3

SELECT
    drone_id,
     MAX (rent_in_dt - rent_out_dt) as daysout
FROM
    drone.rental
WHERE
    rent_in_dt IS NOT NULL
GROUP BY
    drone_id
ORDER BY
    drone_id;

-- Q4

SELECT
    distinct drone_id,
    ( rent_in_dt - rent_out_dt ) AS maxdaysout,
    cust_id
FROM
         drone.cust_train
    NATURAL JOIN drone.rental
WHERE
    rent_in_dt IS NOT NULL
    AND ( drone_id, ( rent_in_dt - rent_out_dt ) ) IN (
        SELECT
            drone_id, MAX(rent_in_dt - rent_out_dt)
        FROM
            drone.rental
        WHERE
            rent_in_dt IS NOT NULL
        GROUP BY
            drone_id
    )
ORDER BY
    drone_id,
    cust_id;

-- Q5

SELECT
    distinct drone_id,
    ( rent_in_dt - rent_out_dt ) AS maxdaysout,
    cust_id
FROM
         drone.cust_train
    NATURAL JOIN drone.rental r1
WHERE
    rent_in_dt IS NOT NULL
    AND ( rent_in_dt - rent_out_dt ) = (
        SELECT
            MAX(rent_in_dt - rent_out_dt)
        FROM
            drone.rental r2
        WHERE
            rent_in_dt IS NOT NULL
            AND r1.drone_id = r2.drone_id
    )
ORDER BY
    drone_id,
    cust_id;

-- Q6

SELECT
    drone_id,
    COUNT(*) AS times_rented
FROM
    drone.rental
WHERE
    rent_in_dt IS NOT NULL
GROUP BY
    drone_id
ORDER BY
    drone_id;

-- Q7

SELECT
    drone_id,
    COUNT(*) AS times_rented,
    to_char(COUNT(*) * 100 /(
        SELECT
            COUNT(rent_in_dt)
        FROM
            drone.rental
    ), '990.99') AS percent_overall
FROM
    drone.rental
WHERE
    rent_in_dt IS NOT NULL
GROUP BY
    drone_id
ORDER BY
    percent_overall DESC;

-- Q8

CREATE TABLE drone_details (
    dd_id        NUMBER(5) NOT NULL,
    dd_pur_date  DATE NOT NULL,
    dd_model     VARCHAR2(50) NOT NULL,
    CONSTRAINT drone_details_pk PRIMARY KEY ( dd_id )
);

INSERT INTO drone_details
    ( SELECT
        drone_id,
        drone_pur_date,
        dt_model
    FROM
             drone.drone
        NATURAL JOIN drone.drone_type
    );

SELECT
    *
FROM
    drone_details
ORDER BY
    dd_id;

-- Q9

CREATE OR REPLACE VIEW maxdaysout_view AS
    SELECT
        drone_id,
        MAX(rent_in_dt - rent_out_dt) AS maxdays
    FROM
        drone.rental
    WHERE
        rent_in_dt IS NOT NULL
    GROUP BY
        drone_id;

select * from maxdaysout_view
order by drone_id;

-- Q10

SELECT
    drone_id,
    ( rent_in_dt - rent_out_dt ) AS maxdaysout,
    cust_id
FROM
         drone.cust_train
    NATURAL JOIN drone.rental
WHERE
    rent_in_dt IS NOT NULL
    AND ( drone_id, ( rent_in_dt - rent_out_dt ) ) IN (
        SELECT
            drone_id, ( rent_in_dt - rent_out_dt )
        FROM
            maxdaysout_view
    )
ORDER BY
    drone_id,
    cust_id;

-- Q11

SELECT
    DRONE_ID,
    COUNT(RENT_OUT_DT) AS TIMES_RENTED
FROM
         DRONE.DRONE
    LEFT OUTER JOIN DRONE.RENTAL USING ( DRONE_ID )
GROUP BY
    DRONE_ID
ORDER BY
    DRONE_ID;SELECT
    DRONE_ID,
    COUNT(RENT_OUT_DT) AS TIMES_RENTED
FROM
         DRONE.DRONE
    JOIN DRONE.RENTAL USING ( DRONE_ID )
GROUP BY
    DRONE_ID
ORDER BY
    DRONE_ID;

-- Q12

SELECT
    DRONE_ID
FROM
    DRONE.DRONE;

SELECT
    DRONE_ID
FROM
    DRONE.RENTAL;

SELECT DISTINCT
    DRONE_ID
FROM
    DRONE.RENTAL;

SELECT
    drone_id,
    to_char(drone_pur_date, 'dd-Mon-YYYY') AS purchasedate,
    drone_cost_hr
FROM
    drone.drone
WHERE
    drone_id IN (
        SELECT
            drone_id
        FROM
            drone.drone
        MINUS
        SELECT
            drone_id
        FROM
            drone.rental
    )
ORDER BY
    drone_id;

-- Q13

SELECT DISTINCT
    CUST_ID,
    CUST_FNAME
    || ' '
    || CUST_LNAME            AS CUSTNAME,
    'Has completed training' AS TRAINING_STATUS
FROM
         DRONE.CUSTOMER
    NATURAL JOIN DRONE.CUST_TRAIN
UNION
SELECT
    CUST_ID,
    CUST_FNAME
    || ' '
    || CUST_LNAME                AS CUSTNAME,
    'Has not completed training' AS TRAINING_STATUS
FROM
    DRONE.CUSTOMER
WHERE
    ( CUST_ID NOT IN (
        SELECT
            CUST_ID
        FROM
            DRONE.CUST_TRAIN
    ) )
ORDER BY
    CUST_ID;


SELECT DISTINCT
    cust_id,
    cust_fname
    || ' '
    || cust_lname AS custname,
    'Has completed training' AS trainingstatus
FROM
         drone.customer
    NATURAL JOIN drone.cust_train
UNION
SELECT
    cust_id,
    cust_fname
    || ' '
    || cust_lname,
    'Has not completed training'
FROM
    drone.customer
WHERE
    cust_id NOT IN (
        SELECT
            cust_id
        FROM
            drone.cust_train
    )
ORDER BY
    cust_id;

-- Q14

SELECT
    emp_no,
    emp_fname,
    emp_lname,
    emp_type
FROM
    drone.employee
WHERE
    emp_lname IN (
        SELECT
            emp_lname
        FROM
            drone.employee
        INTERSECT
        SELECT
            cust_lname
        FROM
            drone.customer
    );

-- Q15

SELECT
    drone_id,
    COUNT(*) AS times_rented,
    to_char(COUNT(*) * 100 /(
        SELECT
            COUNT(rent_in_dt)
        FROM
            drone.rental
    ), '990.99') AS percent_overall
FROM
    drone.rental
WHERE
    rent_in_dt IS NOT NULL
GROUP BY
    drone_id
ORDER BY
    percent_overall DESC;

SELECT
    drone_id,
    COUNT(*) AS times_rented,
    lpad(ltrim(to_char(COUNT(*) * 100 /(
        SELECT
            COUNT(rent_in_dt)
        FROM
            drone.rental
    ), '990.99')),15,'*') AS percent_overall
FROM
    drone.rental
WHERE
    rent_in_dt IS NOT NULL
GROUP BY
    drone_id
ORDER BY
    percent_overall DESC;
SELECT
    emp_no,
    emp_fname,
    emp_lname,
    emp_type
FROM
    drone.employee
WHERE
    emp_lname IN (
        SELECT
            emp_lname
        FROM
            drone.employee
        INTERSECT
        SELECT
            cust_lname
        FROM
            drone.customer
    );
