INSERT INTO users (username, email)
SELECT 'User ' || i, 
'user' || i || '@example.com'
FROM generate_series(1, 10000) AS s(i);

INSERT INTO properties (user_id, address, price)
SELECT (1 + floor(random() * 10000))::int,
         'Address ' || i,
         (100000 + floor(random() * 900000))::decimal(10,2)
FROM generate_series(1, 5000) AS s(i);

INSERT INTO bookings (user_id, property_id, start_date, end_date)
SELECT (1 + floor(random() * 5000))::int,
            (1 + floor(random() * 5000))::int,
            CURRENT_DATE + (i % 30),
            CURRENT_DATE + (i % 30) + (1 + (i % 10))
FROM generate_series(1, 1000000) AS s(i);

INSERT INTO reviews (booking_id, rating, comment)
SELECT (1 + floor(random() * 1000000))::int,
            (1 + floor(random() * 5))::int,
            'Review comment ' || i
FROM generate_series(1, 500000) AS s(i);