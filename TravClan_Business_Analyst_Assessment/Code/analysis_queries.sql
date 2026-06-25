SELECT COUNT(*)
FROM hotel_bookings;
DESCRIBE hotel_bookings;
SELECT *
FROM hotel_bookings
LIMIT 1;
SELECT booking_status, COUNT(*) AS bookings
FROM hotel_bookings
GROUP BY booking_status;
SELECT VERSION();
SELECT
    property_city,
    property_id,
    property_name,
    SUM(total_amount) AS revenue
FROM hotel_bookings
WHERE booking_status = 'Completed'
GROUP BY
    property_city,
    property_id,
    property_name
LIMIT 10;
SELECT VERSION();
WITH property_revenue AS (

    SELECT
        property_city,
        property_id,
        property_name,
        SUM(total_amount) AS revenue

    FROM hotel_bookings

    WHERE booking_status = 'Completed'

    GROUP BY
        property_city,
        property_id,
        property_name

),

ranked_revenue AS (

    SELECT
        property_city,
        property_id,
        property_name,
        revenue,

        RANK() OVER (
            PARTITION BY property_city
            ORDER BY revenue DESC
        ) AS rnk

    FROM property_revenue

)

SELECT
    property_city,
    property_id,
    property_name,
    revenue

FROM ranked_revenue

WHERE rnk = 1

ORDER BY property_city;

SELECT
    customer_id,
    checkin_date,

    LAG(checkin_date) OVER (
        PARTITION BY customer_id
        ORDER BY checkin_date
    ) AS previous_booking

FROM hotel_bookings

WHERE booking_status = 'Completed'

LIMIT 10;
SELECT
    customer_id,
    checkin_date,

    DATEDIFF(
        checkin_date,
        LAG(checkin_date) OVER (
            PARTITION BY customer_id
            ORDER BY checkin_date
        )
    ) AS gap_days

FROM hotel_bookings

WHERE booking_status = 'Completed'

LIMIT 20;
WITH customer_gaps AS (

    SELECT
        customer_id,

        DATEDIFF(
            checkin_date,
            LAG(checkin_date) OVER (
                PARTITION BY customer_id
                ORDER BY checkin_date
            )
        ) AS gap_days

    FROM hotel_bookings

    WHERE booking_status = 'Completed'

),

avg_gap AS (

    SELECT
        customer_id,
        AVG(gap_days) AS avg_gap_days

    FROM customer_gaps

    WHERE gap_days IS NOT NULL

    GROUP BY customer_id

)

SELECT
    COUNT(*) AS customers_under_30_days

FROM avg_gap

WHERE avg_gap_days < 30;
