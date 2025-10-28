USE movie_ticketing;

-- ============================================
-- DROP EXISTING PROCEDURES, FUNCTIONS, AND TRIGGERS
-- ============================================
DROP PROCEDURE IF EXISTS GetAvailableSeats;
DROP PROCEDURE IF EXISTS CreateBooking;
DROP PROCEDURE IF EXISTS GetUserBookings;
DROP PROCEDURE IF EXISTS CancelBooking;
DROP PROCEDURE IF EXISTS UpdatePaymentStatus;
DROP FUNCTION IF EXISTS CalculateTheatreRevenue;
DROP FUNCTION IF EXISTS GetMovieBookingCount;
DROP FUNCTION IF EXISTS IsSeatAvailable;
DROP TRIGGER IF EXISTS after_booking_insert;
DROP TRIGGER IF EXISTS after_ticket_insert;
DROP TRIGGER IF EXISTS before_ticket_insert;
DROP TRIGGER IF EXISTS before_booking_delete;
DROP TABLE IF EXISTS BookingLog;

-- ============================================
-- STORED PROCEDURES
-- ============================================

-- 1. Procedure to get available seats for a show
DELIMITER //
CREATE PROCEDURE GetAvailableSeats(IN p_show_id INT)
BEGIN
    DECLARE v_screen_id INT;
    
    -- Get screen_id for the show
    SELECT screen_id INTO v_screen_id
    FROM ShowTable
    WHERE show_id = p_show_id;
    
    -- Return available seats
    SELECT s.seat_id, s.seat_number, s.seat_type, s.price
    FROM Seat s
    WHERE s.screen_id = v_screen_id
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
    IN p_seat_ids TEXT,
    OUT p_booking_id INT,
    OUT p_total_amount DECIMAL(10,2)
)
BEGIN
    DECLARE v_seat_id INT;
    DECLARE v_seat_price DECIMAL(10,2);
    DECLARE v_pos INT;
    DECLARE v_remaining TEXT;
    
    -- Initialize
    SET p_total_amount = 0;
    SET v_remaining = p_seat_ids;
    
    -- Create booking
    INSERT INTO Booking (user_id, show_id, booking_date)
    VALUES (p_user_id, p_show_id, NOW());
    
    SET p_booking_id = LAST_INSERT_ID();
    
    -- Process each seat_id from comma-separated string
    WHILE LENGTH(v_remaining) > 0 DO
        SET v_pos = LOCATE(',', v_remaining);
        
        IF v_pos > 0 THEN
            SET v_seat_id = CAST(SUBSTRING(v_remaining, 1, v_pos - 1) AS UNSIGNED);
            SET v_remaining = SUBSTRING(v_remaining, v_pos + 1);
        ELSE
            SET v_seat_id = CAST(v_remaining AS UNSIGNED);
            SET v_remaining = '';
        END IF;
        
        -- Get seat price
        SELECT price INTO v_seat_price
        FROM Seat
        WHERE seat_id = v_seat_id;
        
        -- Add to total
        SET p_total_amount = p_total_amount + v_seat_price;
        
        -- Create ticket (trigger will update payment amount)
        INSERT INTO Ticket (booking_id, seat_id)
        VALUES (p_booking_id, v_seat_id);
    END WHILE;
END //
DELIMITER ;

-- 3. Procedure to get user booking history
DELIMITER //
CREATE PROCEDURE GetUserBookings(IN p_user_id INT)
BEGIN
    SELECT 
        b.booking_id,
        m.title,
        t.theatre_name,
        st.showdate,
        st.show_time,
        GROUP_CONCAT(s.seat_number ORDER BY s.seat_number SEPARATOR ', ') AS seats,
        p.amount,
        p.status,
        b.booking_date
    FROM Booking b
    INNER JOIN ShowTable st ON b.show_id = st.show_id
    INNER JOIN Movie m ON st.movie_id = m.movie_id
    INNER JOIN Screen sc ON st.screen_id = sc.screen_id
    INNER JOIN Theatre t ON sc.theatre_id = t.theatre_id
    LEFT JOIN Ticket tk ON b.booking_id = tk.booking_id
    LEFT JOIN Seat s ON tk.seat_id = s.seat_id
    LEFT JOIN Payment p ON b.booking_id = p.booking_id
    WHERE b.user_id = p_user_id
    GROUP BY b.booking_id, m.title, t.theatre_name, st.showdate, st.show_time, p.amount, p.status, b.booking_date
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
    
    -- Delete booking (will trigger before_booking_delete)
    DELETE FROM Booking WHERE booking_id = p_booking_id;
    
    SELECT 'Booking cancelled successfully' AS message;
END //
DELIMITER ;

-- 5. Procedure to update payment status
DELIMITER //
CREATE PROCEDURE UpdatePaymentStatus(
    IN p_booking_id INT,
    IN p_payment_method VARCHAR(20),
    IN p_status VARCHAR(20)
)
BEGIN
    UPDATE Payment
    SET payment_method = p_payment_method,
        status = p_status,
        payment_date = NOW()
    WHERE booking_id = p_booking_id;
    
    SELECT 'Payment updated successfully' AS message;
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
READS SQL DATA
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
READS SQL DATA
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
READS SQL DATA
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

-- Create BookingLog table for audit
CREATE TABLE IF NOT EXISTS BookingLog (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    user_id INT,
    action VARCHAR(50),
    action_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 1. Trigger to automatically create payment record after booking
DELIMITER //
CREATE TRIGGER after_booking_insert
AFTER INSERT ON Booking
FOR EACH ROW
BEGIN
    -- Insert payment record with pending status and 0 amount (will be updated by tickets)
    INSERT INTO Payment (booking_id, amount, payment_date, payment_method, status)
    VALUES (NEW.booking_id, 0, NOW(), 'Pending', 'Pending');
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
-- VERIFY CREATION
-- ============================================

SELECT '✅ All procedures, functions, and triggers created successfully!' AS Status;
SELECT '===========================================' AS '';

-- Show created procedures
SELECT ROUTINE_NAME, ROUTINE_TYPE 
FROM INFORMATION_SCHEMA.ROUTINES 
WHERE ROUTINE_SCHEMA = 'movie_ticketing'
ORDER BY ROUTINE_TYPE, ROUTINE_NAME;

SELECT '===========================================' AS '';

-- Show created triggers
SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'movie_ticketing'
ORDER BY EVENT_OBJECT_TABLE, TRIGGER_NAME;
