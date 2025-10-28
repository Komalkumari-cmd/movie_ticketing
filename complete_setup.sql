-- Complete Movie Ticketing System Setup
-- Run this file once to set up the entire database

DROP DATABASE IF EXISTS movie_ticketing;
CREATE DATABASE movie_ticketing;
USE movie_ticketing;

-- ============================================
-- CREATE TABLES
-- ============================================

-- Create Theatre
CREATE TABLE Theatre (
    theatre_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- Create Screen
CREATE TABLE Screen (
    screen_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_id INT NOT NULL,
    screen_num INT,
    total_seats INT,
    FOREIGN KEY (theatre_id) REFERENCES Theatre(theatre_id)
);

-- Create Movie
CREATE TABLE Movie (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    language VARCHAR(20),
    ReleaseDate DATE,
    duration INT
);

-- Create Show
CREATE TABLE ShowTable (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    screen_id INT NOT NULL,
    movie_id INT NOT NULL,
    showdate DATE NOT NULL,
    show_time DATETIME NOT NULL,
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id)
);

-- Create Seat (with price)
CREATE TABLE Seat (
    seat_id INT PRIMARY KEY AUTO_INCREMENT,
    screen_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    seat_type VARCHAR(20),
    price DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id)
);

-- Create User (with password)
CREATE TABLE User (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    password VARCHAR(255) NOT NULL DEFAULT 'password123'
);

-- Create Booking
CREATE TABLE Booking (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    show_id INT NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (show_id) REFERENCES ShowTable(show_id)
);

-- Create Ticket table
CREATE TABLE Ticket (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    seat_id INT NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id),
    FOREIGN KEY (seat_id) REFERENCES Seat(seat_id)
);

-- Create Payment
CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(20),
    status VARCHAR(20),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);

-- ============================================
-- INSERT SAMPLE DATA
-- ============================================

-- Insert Theatres
INSERT INTO Theatre (theatre_id, theatre_name, location) VALUES
(1, 'PVR Cinemas', 'Bangalore'),
(2, 'INOX', 'Mumbai'),
(3, 'Cinepolis', 'Delhi'),
(4, 'PVR Director''s Cut', 'Chennai'),
(5, 'Cinepolis VIP', 'Hyderabad'),
(6, 'INOX Megaplex', 'Pune');

-- Insert Screens
INSERT INTO Screen (screen_id, theatre_id, screen_num, total_seats) VALUES
(1, 1, 1, 100),
(2, 1, 2, 120),
(3, 2, 1, 80),
(4, 3, 1, 150),
(5, 1, 3, 150),
(6, 2, 2, 100),
(7, 3, 2, 130),
(8, 4, 1, 200),
(9, 5, 1, 80);

-- Insert Movies
INSERT INTO Movie (movie_id, title, genre, language, ReleaseDate, duration) VALUES
(1, 'Inception', 'Sci-Fi', 'English', '2025-10-01', 148),
(2, '3 Idiots', 'Comedy-Drama', 'Hindi', '2025-09-15', 170),
(3, 'Bahubali', 'Action', 'Telugu', '2025-08-20', 160),
(4, 'Interstellar', 'Sci-Fi', 'English', '2025-10-10', 169),
(5, 'Avengers Endgame', 'Action', 'English', '2025-10-15', 181),
(6, 'Dangal', 'Drama', 'Hindi', '2025-09-20', 161),
(7, 'RRR', 'Action', 'Telugu', '2025-10-05', 187),
(8, 'The Dark Knight', 'Action', 'English', '2025-09-10', 152),
(9, 'KGF Chapter 2', 'Action', 'Kannada', '2025-10-12', 168),
(10, 'Dilwale Dulhania Le Jayenge', 'Romance', 'Hindi', '2025-08-25', 189);

-- Insert Shows (Future dates: Nov 1-7, 2025)
INSERT INTO ShowTable (show_id, screen_id, movie_id, showdate, show_time) VALUES
(1, 1, 1, '2025-11-01', '2025-11-01 18:30:00'),
(2, 1, 2, '2025-11-01', '2025-11-01 21:00:00'),
(3, 2, 3, '2025-11-02', '2025-11-02 19:00:00'),
(4, 3, 4, '2025-11-03', '2025-11-03 20:30:00'),
(5, 5, 5, '2025-11-04', '2025-11-04 15:00:00'),
(6, 5, 5, '2025-11-04', '2025-11-04 19:30:00'),
(7, 6, 6, '2025-11-05', '2025-11-05 17:00:00'),
(8, 7, 7, '2025-11-05', '2025-11-05 20:00:00'),
(9, 8, 8, '2025-11-06', '2025-11-06 18:00:00'),
(10, 9, 9, '2025-11-06', '2025-11-06 21:30:00'),
(11, 1, 10, '2025-11-07', '2025-11-07 16:00:00'),
(12, 2, 1, '2025-11-07', '2025-11-07 19:00:00');

-- Insert Seats for all screens
-- Screen 1 (PVR Cinemas - Screen 1) - 100 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
-- Regular seats
(1, 'A1', 'Regular', 200.00), (1, 'A2', 'Regular', 200.00), (1, 'A3', 'Regular', 200.00), (1, 'A4', 'Regular', 200.00), (1, 'A5', 'Regular', 200.00),
(1, 'A6', 'Regular', 200.00), (1, 'A7', 'Regular', 200.00), (1, 'A8', 'Regular', 200.00), (1, 'A9', 'Regular', 200.00), (1, 'A10', 'Regular', 200.00),
(1, 'B1', 'Regular', 200.00), (1, 'B2', 'Regular', 200.00), (1, 'B3', 'Regular', 200.00), (1, 'B4', 'Regular', 200.00), (1, 'B5', 'Regular', 200.00),
(1, 'B6', 'Regular', 200.00), (1, 'B7', 'Regular', 200.00), (1, 'B8', 'Regular', 200.00), (1, 'B9', 'Regular', 200.00), (1, 'B10', 'Regular', 200.00),
-- Premium seats
(1, 'C1', 'Premium', 300.00), (1, 'C2', 'Premium', 300.00), (1, 'C3', 'Premium', 300.00), (1, 'C4', 'Premium', 300.00), (1, 'C5', 'Premium', 300.00),
(1, 'D1', 'Premium', 300.00), (1, 'D2', 'Premium', 300.00), (1, 'D3', 'Premium', 300.00), (1, 'D4', 'Premium', 300.00), (1, 'D5', 'Premium', 300.00),
(1, 'E1', 'Premium', 300.00), (1, 'E2', 'Premium', 300.00), (1, 'E3', 'Premium', 300.00), (1, 'E4', 'Premium', 300.00), (1, 'E5', 'Premium', 300.00),
-- VIP seats
(1, 'F1', 'VIP', 500.00), (1, 'F2', 'VIP', 500.00), (1, 'F3', 'VIP', 500.00), (1, 'F4', 'VIP', 500.00), (1, 'F5', 'VIP', 500.00),
(1, 'G1', 'VIP', 500.00), (1, 'G2', 'VIP', 500.00), (1, 'G3', 'VIP', 500.00), (1, 'G4', 'VIP', 500.00), (1, 'G5', 'VIP', 500.00);

-- Screen 2 (PVR Cinemas - Screen 2) - 120 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
-- Regular seats
(2, 'A1', 'Regular', 180.00), (2, 'A2', 'Regular', 180.00), (2, 'A3', 'Regular', 180.00), (2, 'A4', 'Regular', 180.00), (2, 'A5', 'Regular', 180.00),
(2, 'A6', 'Regular', 180.00), (2, 'A7', 'Regular', 180.00), (2, 'A8', 'Regular', 180.00), (2, 'A9', 'Regular', 180.00), (2, 'A10', 'Regular', 180.00),
(2, 'B1', 'Regular', 180.00), (2, 'B2', 'Regular', 180.00), (2, 'B3', 'Regular', 180.00), (2, 'B4', 'Regular', 180.00), (2, 'B5', 'Regular', 180.00),
(2, 'B6', 'Regular', 180.00), (2, 'B7', 'Regular', 180.00), (2, 'B8', 'Regular', 180.00), (2, 'B9', 'Regular', 180.00), (2, 'B10', 'Regular', 180.00),
-- Premium seats
(2, 'C1', 'Premium', 280.00), (2, 'C2', 'Premium', 280.00), (2, 'C3', 'Premium', 280.00), (2, 'C4', 'Premium', 280.00), (2, 'C5', 'Premium', 280.00),
(2, 'D1', 'Premium', 280.00), (2, 'D2', 'Premium', 280.00), (2, 'D3', 'Premium', 280.00), (2, 'D4', 'Premium', 280.00), (2, 'D5', 'Premium', 280.00),
-- VIP seats
(2, 'E1', 'VIP', 450.00), (2, 'E2', 'VIP', 450.00), (2, 'E3', 'VIP', 450.00), (2, 'E4', 'VIP', 450.00), (2, 'E5', 'VIP', 450.00),
(2, 'F1', 'VIP', 450.00), (2, 'F2', 'VIP', 450.00), (2, 'F3', 'VIP', 450.00), (2, 'F4', 'VIP', 450.00), (2, 'F5', 'VIP', 450.00);

-- Screen 3 (INOX - Screen 1) - 80 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
-- Regular seats
(3, 'A1', 'Regular', 220.00), (3, 'A2', 'Regular', 220.00), (3, 'A3', 'Regular', 220.00), (3, 'A4', 'Regular', 220.00), (3, 'A5', 'Regular', 220.00),
(3, 'B1', 'Regular', 220.00), (3, 'B2', 'Regular', 220.00), (3, 'B3', 'Regular', 220.00), (3, 'B4', 'Regular', 220.00), (3, 'B5', 'Regular', 220.00),
(3, 'C1', 'Regular', 220.00), (3, 'C2', 'Regular', 220.00), (3, 'C3', 'Regular', 220.00), (3, 'C4', 'Regular', 220.00), (3, 'C5', 'Regular', 220.00),
-- Premium seats
(3, 'D1', 'Premium', 320.00), (3, 'D2', 'Premium', 320.00), (3, 'D3', 'Premium', 320.00), (3, 'D4', 'Premium', 320.00), (3, 'D5', 'Premium', 320.00),
(3, 'E1', 'Premium', 320.00), (3, 'E2', 'Premium', 320.00), (3, 'E3', 'Premium', 320.00), (3, 'E4', 'Premium', 320.00), (3, 'E5', 'Premium', 320.00),
-- VIP seats
(3, 'F1', 'VIP', 520.00), (3, 'F2', 'VIP', 520.00), (3, 'F3', 'VIP', 520.00), (3, 'F4', 'VIP', 520.00), (3, 'F5', 'VIP', 520.00);

-- Screen 4 (Cinepolis - Screen 1) - 150 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
-- Regular seats
(4, 'A1', 'Regular', 250.00), (4, 'A2', 'Regular', 250.00), (4, 'A3', 'Regular', 250.00), (4, 'A4', 'Regular', 250.00), (4, 'A5', 'Regular', 250.00),
(4, 'A6', 'Regular', 250.00), (4, 'A7', 'Regular', 250.00), (4, 'A8', 'Regular', 250.00), (4, 'A9', 'Regular', 250.00), (4, 'A10', 'Regular', 250.00),
(4, 'B1', 'Regular', 250.00), (4, 'B2', 'Regular', 250.00), (4, 'B3', 'Regular', 250.00), (4, 'B4', 'Regular', 250.00), (4, 'B5', 'Regular', 250.00),
(4, 'B6', 'Regular', 250.00), (4, 'B7', 'Regular', 250.00), (4, 'B8', 'Regular', 250.00), (4, 'B9', 'Regular', 250.00), (4, 'B10', 'Regular', 250.00),
-- Premium seats
(4, 'C1', 'Premium', 350.00), (4, 'C2', 'Premium', 350.00), (4, 'C3', 'Premium', 350.00), (4, 'C4', 'Premium', 350.00), (4, 'C5', 'Premium', 350.00),
(4, 'D1', 'Premium', 350.00), (4, 'D2', 'Premium', 350.00), (4, 'D3', 'Premium', 350.00), (4, 'D4', 'Premium', 350.00), (4, 'D5', 'Premium', 350.00),
(4, 'E1', 'Premium', 350.00), (4, 'E2', 'Premium', 350.00), (4, 'E3', 'Premium', 350.00), (4, 'E4', 'Premium', 350.00), (4, 'E5', 'Premium', 350.00),
-- VIP seats
(4, 'F1', 'VIP', 550.00), (4, 'F2', 'VIP', 550.00), (4, 'F3', 'VIP', 550.00), (4, 'F4', 'VIP', 550.00), (4, 'F5', 'VIP', 550.00),
(4, 'G1', 'VIP', 550.00), (4, 'G2', 'VIP', 550.00), (4, 'G3', 'VIP', 550.00), (4, 'G4', 'VIP', 550.00), (4, 'G5', 'VIP', 550.00);

-- Screen 5 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(5, 'A1', 'Regular', 200.00), (5, 'A2', 'Regular', 200.00), (5, 'A3', 'Regular', 200.00), (5, 'A4', 'Regular', 200.00), (5, 'A5', 'Regular', 200.00),
(5, 'B1', 'Premium', 300.00), (5, 'B2', 'Premium', 300.00), (5, 'B3', 'Premium', 300.00), (5, 'B4', 'Premium', 300.00), (5, 'B5', 'Premium', 300.00),
(5, 'C1', 'VIP', 500.00), (5, 'C2', 'VIP', 500.00), (5, 'C3', 'VIP', 500.00);

-- Screen 6 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(6, 'A1', 'Regular', 180.00), (6, 'A2', 'Regular', 180.00), (6, 'A3', 'Regular', 180.00), (6, 'A4', 'Regular', 180.00), (6, 'A5', 'Regular', 180.00),
(6, 'B1', 'Premium', 280.00), (6, 'B2', 'Premium', 280.00), (6, 'B3', 'Premium', 280.00), (6, 'B4', 'Premium', 280.00),
(6, 'C1', 'VIP', 450.00), (6, 'C2', 'VIP', 450.00), (6, 'C3', 'VIP', 450.00);

-- Screen 7 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(7, 'A1', 'Regular', 220.00), (7, 'A2', 'Regular', 220.00), (7, 'A3', 'Regular', 220.00), (7, 'A4', 'Regular', 220.00), (7, 'A5', 'Regular', 220.00),
(7, 'B1', 'Premium', 320.00), (7, 'B2', 'Premium', 320.00), (7, 'B3', 'Premium', 320.00), (7, 'B4', 'Premium', 320.00),
(7, 'C1', 'VIP', 520.00), (7, 'C2', 'VIP', 520.00), (7, 'C3', 'VIP', 520.00);

-- Screen 8 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(8, 'A1', 'Regular', 250.00), (8, 'A2', 'Regular', 250.00), (8, 'A3', 'Regular', 250.00), (8, 'A4', 'Regular', 250.00), (8, 'A5', 'Regular', 250.00),
(8, 'B1', 'Premium', 350.00), (8, 'B2', 'Premium', 350.00), (8, 'B3', 'Premium', 350.00), (8, 'B4', 'Premium', 350.00),
(8, 'C1', 'VIP', 550.00), (8, 'C2', 'VIP', 550.00), (8, 'C3', 'VIP', 550.00);

-- Screen 9 seats
INSERT INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(9, 'A1', 'Regular', 200.00), (9, 'A2', 'Regular', 200.00), (9, 'A3', 'Regular', 200.00), (9, 'A4', 'Regular', 200.00),
(9, 'B1', 'Premium', 300.00), (9, 'B2', 'Premium', 300.00), (9, 'B3', 'Premium', 300.00),
(9, 'C1', 'VIP', 500.00), (9, 'C2', 'VIP', 500.00);

-- Insert Users (with passwords)
INSERT INTO User (user_id, user_name, email, phone, password) VALUES
(1, 'Rahul Mehta', 'rahul@example.com', '9876543210', 'password123'),
(2, 'Ananya Sharma', 'ananya@example.com', '9876501234', 'password123'),
(3, 'John Doe', 'john@example.com', '9998887776', 'password123'),
(4, 'Priya Singh', 'priya@example.com', '9876123456', 'password123'),
(5, 'Amit Kumar', 'amit@example.com', '9876234567', 'pass123'),
(6, 'Sneha Patel', 'sneha@example.com', '9876345678', 'pass123'),
(7, 'Vikram Singh', 'vikram@example.com', '9876456789', 'pass123'),
(8, 'Meera Reddy', 'meera@example.com', '9876567890', 'pass123'),
(9, 'Rajesh Gupta', 'rajesh@example.com', '9876678901', 'pass123'),
(10, 'Kavita Sharma', 'kavita@example.com', '9876789012', 'pass123');

-- Insert Sample Bookings
INSERT INTO Booking (booking_id, user_id, show_id, booking_date) VALUES
(1, 1, 1, '2025-10-20 10:00:00'),
(2, 2, 2, '2025-10-20 11:30:00'),
(3, 3, 3, '2025-10-21 09:15:00'),
(4, 4, 4, '2025-10-21 14:00:00'),
(5, 5, 5, '2025-10-25 10:30:00'),
(6, 6, 6, '2025-10-25 11:00:00'),
(7, 7, 7, '2025-10-25 12:15:00'),
(8, 8, 8, '2025-10-25 14:00:00');

-- Insert Sample Tickets
INSERT INTO Ticket (ticket_id, booking_id, seat_id) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 2, 21),
(4, 3, 41),
(5, 4, 61),
(6, 5, 91),
(7, 5, 92),
(8, 6, 51),
(9, 7, 71),
(10, 7, 72),
(11, 8, 101),
(12, 8, 102),
(13, 8, 103);

-- Insert Sample Payments
INSERT INTO Payment (payment_id, booking_id, amount, payment_date, payment_method, status) VALUES
(1, 1, 400.00, '2025-10-20 10:01:00', 'Credit Card', 'Success'),
(2, 2, 300.00, '2025-10-20 11:32:00', 'UPI', 'Success'),
(3, 3, 520.00, '2025-10-21 09:17:00', 'Debit Card', 'Pending'),
(4, 4, 550.00, '2025-10-21 14:03:00', 'Cash', 'Success'),
(5, 5, 400.00, '2025-10-25 10:31:00', 'UPI', 'Success'),
(6, 6, 200.00, '2025-10-25 11:02:00', 'Credit Card', 'Success'),
(7, 7, 440.00, '2025-10-25 12:17:00', 'Debit Card', 'Success'),
(8, 8, 750.00, '2025-10-25 14:03:00', 'Net Banking', 'Success');

-- ============================================
-- CREATE STORED PROCEDURES, FUNCTIONS, AND TRIGGERS
-- ============================================

-- Create BookingLog table for audit
CREATE TABLE BookingLog (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    user_id INT,
    action VARCHAR(50),
    action_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Procedure 1: Get Available Seats
DELIMITER //
CREATE PROCEDURE GetAvailableSeats(IN p_show_id INT)
BEGIN
    DECLARE v_screen_id INT;
    SELECT screen_id INTO v_screen_id FROM ShowTable WHERE show_id = p_show_id;
    
    SELECT s.seat_id, s.seat_number, s.seat_type, s.price
    FROM Seat s
    WHERE s.screen_id = v_screen_id
    AND s.seat_id NOT IN (
        SELECT t.seat_id FROM Ticket t
        INNER JOIN Booking b ON t.booking_id = b.booking_id
        WHERE b.show_id = p_show_id
    )
    ORDER BY s.seat_number;
END //
DELIMITER ;

-- Procedure 2: Create Booking
DELIMITER //
CREATE PROCEDURE CreateBooking(
    IN p_user_id INT, IN p_show_id INT, IN p_seat_ids TEXT,
    OUT p_booking_id INT, OUT p_total_amount DECIMAL(10,2)
)
BEGIN
    DECLARE v_seat_id INT;
    DECLARE v_seat_price DECIMAL(10,2);
    DECLARE v_pos INT;
    DECLARE v_remaining TEXT;
    
    SET p_total_amount = 0;
    SET v_remaining = p_seat_ids;
    
    INSERT INTO Booking (user_id, show_id, booking_date) VALUES (p_user_id, p_show_id, NOW());
    SET p_booking_id = LAST_INSERT_ID();
    
    WHILE LENGTH(v_remaining) > 0 DO
        SET v_pos = LOCATE(',', v_remaining);
        IF v_pos > 0 THEN
            SET v_seat_id = CAST(SUBSTRING(v_remaining, 1, v_pos - 1) AS UNSIGNED);
            SET v_remaining = SUBSTRING(v_remaining, v_pos + 1);
        ELSE
            SET v_seat_id = CAST(v_remaining AS UNSIGNED);
            SET v_remaining = '';
        END IF;
        
        SELECT price INTO v_seat_price FROM Seat WHERE seat_id = v_seat_id;
        SET p_total_amount = p_total_amount + v_seat_price;
        INSERT INTO Ticket (booking_id, seat_id) VALUES (p_booking_id, v_seat_id);
    END WHILE;
END //
DELIMITER ;

-- Procedure 3: Get User Bookings
DELIMITER //
CREATE PROCEDURE GetUserBookings(IN p_user_id INT)
BEGIN
    SELECT b.booking_id, m.title, t.theatre_name, st.showdate, st.show_time,
           GROUP_CONCAT(s.seat_number ORDER BY s.seat_number SEPARATOR ', ') AS seats,
           p.amount, p.status, b.booking_date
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

-- Procedure 4: Update Payment Status
DELIMITER //
CREATE PROCEDURE UpdatePaymentStatus(IN p_booking_id INT, IN p_payment_method VARCHAR(20), IN p_status VARCHAR(20))
BEGIN
    UPDATE Payment SET payment_method = p_payment_method, status = p_status, payment_date = NOW()
    WHERE booking_id = p_booking_id;
END //
DELIMITER ;

-- Function 1: Calculate Theatre Revenue
DELIMITER //
CREATE FUNCTION CalculateTheatreRevenue(p_theatre_id INT) RETURNS DECIMAL(10,2)
DETERMINISTIC READS SQL DATA
BEGIN
    DECLARE total_revenue DECIMAL(10,2);
    SELECT COALESCE(SUM(p.amount), 0) INTO total_revenue
    FROM Payment p
    INNER JOIN Booking b ON p.booking_id = b.booking_id
    INNER JOIN ShowTable st ON b.show_id = st.show_id
    INNER JOIN Screen sc ON st.screen_id = sc.screen_id
    WHERE sc.theatre_id = p_theatre_id AND p.status = 'Success';
    RETURN total_revenue;
END //
DELIMITER ;

-- Function 2: Get Movie Booking Count
DELIMITER //
CREATE FUNCTION GetMovieBookingCount(p_movie_id INT) RETURNS INT
DETERMINISTIC READS SQL DATA
BEGIN
    DECLARE booking_count INT;
    SELECT COUNT(DISTINCT b.booking_id) INTO booking_count
    FROM Booking b INNER JOIN ShowTable st ON b.show_id = st.show_id
    WHERE st.movie_id = p_movie_id;
    RETURN booking_count;
END //
DELIMITER ;

-- Function 3: Check Seat Availability
DELIMITER //
CREATE FUNCTION IsSeatAvailable(p_seat_id INT, p_show_id INT) RETURNS BOOLEAN
DETERMINISTIC READS SQL DATA
BEGIN
    RETURN NOT EXISTS(
        SELECT 1 FROM Ticket t
        INNER JOIN Booking b ON t.booking_id = b.booking_id
        WHERE t.seat_id = p_seat_id AND b.show_id = p_show_id
    );
END //
DELIMITER ;

-- Trigger 1: Auto-create payment after booking
DELIMITER //
CREATE TRIGGER after_booking_insert AFTER INSERT ON Booking FOR EACH ROW
BEGIN
    INSERT INTO Payment (booking_id, amount, payment_date, payment_method, status)
    VALUES (NEW.booking_id, 0, NOW(), 'Pending', 'Pending');
END //
DELIMITER ;

-- Trigger 2: Update payment amount when ticket added
DELIMITER //
CREATE TRIGGER after_ticket_insert AFTER INSERT ON Ticket FOR EACH ROW
BEGIN
    DECLARE seat_price DECIMAL(10,2);
    SELECT price INTO seat_price FROM Seat WHERE seat_id = NEW.seat_id;
    UPDATE Payment SET amount = amount + seat_price WHERE booking_id = NEW.booking_id;
END //
DELIMITER ;

-- Trigger 3: Prevent double booking
DELIMITER //
CREATE TRIGGER before_ticket_insert BEFORE INSERT ON Ticket FOR EACH ROW
BEGIN
    DECLARE show_id_val INT;
    DECLARE seat_booked INT;
    SELECT show_id INTO show_id_val FROM Booking WHERE booking_id = NEW.booking_id;
    SELECT COUNT(*) INTO seat_booked FROM Ticket t
    INNER JOIN Booking b ON t.booking_id = b.booking_id
    WHERE t.seat_id = NEW.seat_id AND b.show_id = show_id_val;
    IF seat_booked > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Seat already booked for this show';
    END IF;
END //
DELIMITER ;

-- Trigger 4: Log booking cancellations
DELIMITER //
CREATE TRIGGER before_booking_delete BEFORE DELETE ON Booking FOR EACH ROW
BEGIN
    INSERT INTO BookingLog (booking_id, user_id, action, action_date)
    VALUES (OLD.booking_id, OLD.user_id, 'CANCELLED', NOW());
END //
DELIMITER ;

-- ============================================
-- DISPLAY SUMMARY
-- ============================================

SELECT '✅ Database setup completed successfully!' as Status;
SELECT '===========================================' as '';
SELECT 'SUMMARY' as '';
SELECT '===========================================' as '';
SELECT COUNT(*) as Total_Theatres FROM Theatre;
SELECT COUNT(*) as Total_Screens FROM Screen;
SELECT COUNT(*) as Total_Movies FROM Movie;
SELECT COUNT(*) as Total_Shows FROM ShowTable;
SELECT COUNT(*) as Total_Seats FROM Seat;
SELECT COUNT(*) as Total_Users FROM User;
SELECT COUNT(*) as Total_Bookings FROM Booking;
SELECT '===========================================' as '';
SELECT 'PROCEDURES AND FUNCTIONS' as '';
SELECT ROUTINE_NAME, ROUTINE_TYPE FROM INFORMATION_SCHEMA.ROUTINES 
WHERE ROUTINE_SCHEMA = 'movie_ticketing' ORDER BY ROUTINE_TYPE, ROUTINE_NAME;
SELECT '===========================================' as '';
SELECT 'TRIGGERS' as '';
SELECT TRIGGER_NAME, EVENT_OBJECT_TABLE FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'movie_ticketing' ORDER BY EVENT_OBJECT_TABLE;
SELECT '===========================================' as '';
SELECT 'Default user passwords: password123 or pass123' as Info;
SELECT '===========================================' as '';
