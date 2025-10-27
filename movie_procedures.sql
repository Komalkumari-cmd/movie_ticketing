use movie_ticketing;

-- ============================================
-- STORED PROCEDURES
-- ============================================

-- 1. Procedure to get available seats for a show
DELIMITER //
CREATE PROCEDURE GetAvailableSeats(IN p_show_id INT)
BEGIN
    SELECT s.seat_id, s.seat_number, s.seat_type, s.price
    FROM Seat s
    INNER JOIN ShowTable st ON s.screen_id = st.screen_id
    WHERE st.show_id = p_show_id
    AND s.seat_id NOT IN (
        SELECT t.seat_id 
        FROM Ticket t
        INNER JOIN Booking b ON t.booking_id = b.booking_id
        WHERE b.show_id = p_show_id
    )
    ORDER BY s.seat_number;
END //
DELIMITER ;

-- 2. Procedure to create a booking with multiple seats
DELIMITER //
CREATE PROCEDURE CreateBooking(
    IN p_user_id INT,
    IN p_show_id INT,
    IN p_seat_ids VARCHAR(255),
    OUT p_booking_id INT,
    OUT p_total_amount DECIMAL(10,2)
)
BEGIN
    DECLARE seat_id_val INT;
    DECLARE done INT DEFAULT FALSE;
    DECLARE seat_cursor CURSOR FOR 
        SELECT CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(p_seat_ids, ',', numbers.n), ',', -1) AS UNSIGNED) AS seat_id
        FROM (SELECT 1 n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
              UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) numbers
        WHERE CHAR_LENGTH(p_seat_ids) - CHAR_LENGTH(REPLACE(p_seat_ids, ',', '')) >= numbers.n - 1;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    -- Create booking
    INSERT INTO Booking (user_id, show_id, booking_date)
    VALUES (p_user_id, p_show_id, NOW());
    
    SET p_booking_id = LAST_INSERT_ID();
    
    -- Add tickets for each seat
    OPEN seat_cursor;
    read_loop: LOOP
        FETCH seat_cursor INTO seat_id_val;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        INSERT INTO Ticket (booking_id, seat_id)
        VALUES (p_booking_id, seat_id_val);
    END LOOP;
    CLOSE seat_cursor;
    
    -- Calculate total amount
    SELECT SUM(s.price) INTO p_total_amount
    FROM Ticket t
    INNER JOIN Seat s ON t.seat_id = s.seat_id
    WHERE t.booking_id = p_booking_id;
END //
DELIMITER ;

-- 3. Procedure to get user booking history
DELIMITER //
CREATE PROCEDURE GetUserBookings(IN p_user_id INT)
BEGIN
    SELECT 
        b.booking_id,
        m.title AS movie_name,
        t.theatre_name,
        st.showdate,
        st.show_time,
        GROUP_CONCAT(s.seat_number) AS seats,
        p.amount,
        p.status AS payment_status
    FROM Booking b
    INNER JOIN ShowTable st ON b.show_id = st.show_id
    INNER JOIN Movie m ON st.movie_id = m.movie_id
    INNER JOIN Screen sc ON st.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    LEFT JOIN Ticket tk ON b.booking_id = tk.booking_id
    LEFT JOIN Seat s ON tk.seat_id = s.seat_id
    LEFT JOIN Payment p ON b.booking_id = p.booking_id
    WHERE b.user_id = p_user_id
    GROUP BY b.booking_id
    ORDER BY b.booking_date DESC;
END //
DELIMITER ;

-- 4. Procedure to cancel booking
DELIMITER //
CREATE PROCEDURE CancelBooking(IN p_booking_id INT)
BEGIN
    -- Delete tickets
    DELETE FROM Ticket WHERE booking_id = p_booking_id;
    
    -- Update payment status
    UPDATE Payment 
    SET status = 'Cancelled' 
    WHERE booking_id = p_booking_id;
    
    -- Delete booking
    DELETE FROM Booking WHERE booking_id = p_booking_id;
    
    SELECT 'Booking cancelled successfully' AS message;
END //
DELIMITER ;

-- ============================================
-- FUNCTIONS
-- ============================================

-- 1. Function to calculate total revenue for a theatre
DELIMITER //
CREATE FUNCTION CalculateTheatreRevenue(p_theatre_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total_revenue DECIMAL(10,2);
    
    SELECT COALESCE(SUM(p.amount), 0) INTO total_revenue
    FROM Payment p
    INNER JOIN Booking b ON p.booking_id = b.booking_id
    INNER JOIN ShowTable st ON b.show_id = st.show_id
    INNER JOIN Screen sc ON st.screen_id = sc.screen_id
    WHERE sc.theatre_id = p_theatre_id
    AND p.status = 'Success';
    
    RETURN total_revenue;
END //
DELIMITER ;

-- 2. Function to get number of bookings for a movie
DELIMITER //
CREATE FUNCTION GetMovieBookingCount(p_movie_id INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE booking_count INT;
    
    SELECT COUNT(DISTINCT b.booking_id) INTO booking_count
    FROM Booking b
    INNER JOIN ShowTable st ON b.show_id = st.show_id
    WHERE st.movie_id = p_movie_id;
    
    RETURN booking_count;
END //
DELIMITER ;

-- 3. Function to check seat availability
DELIMITER //
CREATE FUNCTION IsSeatAvailable(p_seat_id INT, p_show_id INT)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    DECLARE is_available BOOLEAN;
    
    SELECT NOT EXISTS(
        SELECT 1
        FROM Ticket t
        INNER JOIN Booking b ON t.booking_id = b.booking_id
        WHERE t.seat_id = p_seat_id AND b.show_id = p_show_id
    ) INTO is_available;
    
    RETURN is_available;
END //
DELIMITER ;

-- ============================================
-- TRIGGERS
-- ============================================

-- 1. Trigger to automatically create payment record after booking
DELIMITER //
CREATE TRIGGER after_booking_insert
AFTER INSERT ON Booking
FOR EACH ROW
BEGIN
    DECLARE total_amt DECIMAL(10,2);
    
    -- Calculate amount from seats (will be 0 initially, updated by ticket inserts)
    SET total_amt = 0;
    
    -- Insert payment record with pending status
    INSERT INTO Payment (booking_id, amount, payment_date, payment_method, status)
    VALUES (NEW.booking_id, total_amt, NOW(), 'Pending', 'Pending');
END //
DELIMITER ;

-- 2. Trigger to update payment amount when ticket is added
DELIMITER //
CREATE TRIGGER after_ticket_insert
AFTER INSERT ON Ticket
FOR EACH ROW
BEGIN
    DECLARE seat_price DECIMAL(10,2);
    
    -- Get seat price
    SELECT price INTO seat_price
    FROM Seat
    WHERE seat_id = NEW.seat_id;
    
    -- Update payment amount
    UPDATE Payment
    SET amount = amount + seat_price
    WHERE booking_id = NEW.booking_id;
END //
DELIMITER ;

-- 3. Trigger to prevent double booking
DELIMITER //
CREATE TRIGGER before_ticket_insert
BEFORE INSERT ON Ticket
FOR EACH ROW
BEGIN
    DECLARE show_id_val INT;
    DECLARE seat_booked INT;
    
    -- Get show_id for this booking
    SELECT show_id INTO show_id_val
    FROM Booking
    WHERE booking_id = NEW.booking_id;
    
    -- Check if seat is already booked for this show
    SELECT COUNT(*) INTO seat_booked
    FROM Ticket t
    INNER JOIN Booking b ON t.booking_id = b.booking_id
    WHERE t.seat_id = NEW.seat_id 
    AND b.show_id = show_id_val;
    
    IF seat_booked > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat already booked for this show';
    END IF;
END //
DELIMITER ;

-- 4. Trigger to log booking cancellations
CREATE TABLE BookingLog (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    user_id INT,
    action VARCHAR(50),
    action_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER before_booking_delete
BEFORE DELETE ON Booking
FOR EACH ROW
BEGIN
    INSERT INTO BookingLog (booking_id, user_id, action, action_date)
    VALUES (OLD.booking_id, OLD.user_id, 'CANCELLED', NOW());
END //
DELIMITER ;

-- ============================================
-- COMPLEX QUERIES FOR ANALYSIS
-- ============================================

-- Most popular movies by booking count
SELECT 
    m.title,
    m.genre,
    COUNT(DISTINCT b.booking_id) as total_bookings,
    SUM(p.amount) as total_revenue
FROM Movie m
INNER JOIN ShowTable st ON m.movie_id = st.movie_id
INNER JOIN Booking b ON st.show_id = b.show_id
INNER JOIN Payment p ON b.booking_id = p.booking_id
WHERE p.status = 'Success'
GROUP BY m.movie_id
ORDER BY total_bookings DESC;

-- Theatre revenue comparison
SELECT 
    t.theatre_name,
    t.location,
    COUNT(DISTINCT b.booking_id) as total_bookings,
    SUM(p.amount) as total_revenue,
    AVG(p.amount) as avg_booking_value
FROM Theatre t
INNER JOIN Screen sc ON t.theatre_id = sc.theatre_id
INNER JOIN ShowTable st ON sc.screen_id = st.screen_id
INNER JOIN Booking b ON st.show_id = b.show_id
INNER JOIN Payment p ON b.booking_id = p.booking_id
WHERE p.status = 'Success'
GROUP BY t.theatre_id;

-- Seat type preference analysis
SELECT 
    s.seat_type,
    COUNT(t.ticket_id) as tickets_sold,
    SUM(s.price) as total_revenue
FROM Seat s
INNER JOIN Ticket t ON s.seat_id = t.seat_id
INNER JOIN Booking b ON t.booking_id = b.booking_id
INNER JOIN Payment p ON b.booking_id = p.booking_id
WHERE p.status = 'Success'
GROUP BY s.seat_type
ORDER BY tickets_sold DESC;