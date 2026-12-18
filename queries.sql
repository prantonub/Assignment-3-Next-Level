-- Query 1: Booking History
SELECT
    bookings.id AS booking_id,
    users.name AS attendee_name,
    events.id AS event_id,
    events.title AS event_title,
    bookings.tickets_booked AS tickets_booked,
    bookings.total_price AS total_price,
    bookings.status AS status
FROM bookings
INNER JOIN users ON bookings.attendee_id = users.id
INNER JOIN events ON bookings.event_id = events.id
ORDER BY bookings.id ASC;


-- Query 2: Events with No Booking History
SELECT
    events.id AS event_id,
    events.title AS title,
    events.category AS category
FROM events
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings
    WHERE bookings.event_id = events.id
)
ORDER BY events.id ASC;


-- Query 3: Available Tech Events
SELECT
    events.id AS event_id,
    events.title AS title,
    events.available_seats AS available_seats,
    events.price AS price
FROM events
WHERE events.category = 'tech'
  AND events.available_seats > 0
  AND events.date >= TIMESTAMPTZ '2027-02-01 09:00:00+06'
ORDER BY events.date ASC, events.id ASC;


-- Query 4: Ticket Sales and Revenue
SELECT
    events.id AS event_id,
    events.title AS title,
    COUNT(bookings.id) AS confirmed_bookings,
    SUM(bookings.tickets_booked) AS tickets_sold,
    SUM(bookings.total_price) AS revenue
FROM events
INNER JOIN bookings ON events.id = bookings.event_id
WHERE bookings.status = 'confirmed'
GROUP BY events.id, events.title
HAVING COUNT(bookings.id) > 2
ORDER BY revenue DESC, events.id ASC;