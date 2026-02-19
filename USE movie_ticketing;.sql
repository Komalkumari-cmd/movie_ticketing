USE movie_ticketing;

-- Clear any previous profiling data
SET profiling = 0;
SET profiling = 1;

-- Run the JOIN query (BEFORE optimization)
SELECT 
    b.booking_id,
    b.user_id,
    b.booking_date,
    t.ticket_id,
    t.seat_id,
    s.seat_number,
    s.seat_type,
    s.price
FROM Booking b
INNER JOIN Ticket t ON b.booking_id = t.booking_id
INNER JOIN Seat s ON t.seat_id = s.seat_id;

-- View all profiles
SHOW PROFILES;