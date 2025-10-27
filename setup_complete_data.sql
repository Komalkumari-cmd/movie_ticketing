USE movie_ticketing;

-- Add password column if it doesn't exist
SET @col_exists = 0;
SELECT COUNT(*) INTO @col_exists 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = 'movie_ticketing' 
AND TABLE_NAME = 'User' 
AND COLUMN_NAME = 'password';

SET @query = IF(@col_exists = 0, 
    'ALTER TABLE User ADD COLUMN password VARCHAR(255) NOT NULL DEFAULT "password123"',
    'SELECT "Password column already exists" AS message');
PREPARE stmt FROM @query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Update existing users with default password if they don't have one
UPDATE User SET password = 'password123' WHERE password IS NULL OR password = '';

-- Update movie release dates
UPDATE Movie SET ReleaseDate = '2025-10-01' WHERE movie_id = 1;
UPDATE Movie SET ReleaseDate = '2025-09-15' WHERE movie_id = 2;
UPDATE Movie SET ReleaseDate = '2025-08-20' WHERE movie_id = 3;
UPDATE Movie SET ReleaseDate = '2025-10-10' WHERE movie_id = 4;

-- Update show dates to future dates
UPDATE ShowTable SET showdate = '2025-11-01', show_time = '2025-11-01 18:30:00' WHERE show_id = 1;
UPDATE ShowTable SET showdate = '2025-11-01', show_time = '2025-11-01 21:00:00' WHERE show_id = 2;
UPDATE ShowTable SET showdate = '2025-11-02', show_time = '2025-11-02 19:00:00' WHERE show_id = 3;
UPDATE ShowTable SET showdate = '2025-11-03', show_time = '2025-11-03 20:30:00' WHERE show_id = 4;

-- Add more theatres
INSERT IGNORE INTO Theatre (theatre_id, theatre_name, location) VALUES
(4, 'PVR Director''s Cut', 'Chennai'),
(5, 'Cinepolis VIP', 'Hyderabad'),
(6, 'INOX Megaplex', 'Pune');

-- Add more screens
INSERT IGNORE INTO Screen (screen_id, theatre_id, screen_num, total_seats) VALUES
(5, 1, 3, 150),
(6, 2, 2, 100),
(7, 3, 2, 130),
(8, 4, 1, 200),
(9, 5, 1, 80);

-- Add more movies
INSERT IGNORE INTO Movie (movie_id, title, genre, language, ReleaseDate, duration) VALUES
(5, 'Avengers Endgame', 'Action', 'English', '2025-10-15', 181),
(6, 'Dangal', 'Drama', 'Hindi', '2025-09-20', 161),
(7, 'RRR', 'Action', 'Telugu', '2025-10-05', 187),
(8, 'The Dark Knight', 'Action', 'English', '2025-09-10', 152),
(9, 'KGF Chapter 2', 'Action', 'Kannada', '2025-10-12', 168),
(10, 'Dilwale Dulhania Le Jayenge', 'Romance', 'Hindi', '2025-08-25', 189);

-- Add more shows
INSERT IGNORE INTO ShowTable (show_id, screen_id, movie_id, showdate, show_time) VALUES
(5, 5, 5, '2025-11-04', '2025-11-04 15:00:00'),
(6, 5, 5, '2025-11-04', '2025-11-04 19:30:00'),
(7, 6, 6, '2025-11-05', '2025-11-05 17:00:00'),
(8, 7, 7, '2025-11-05', '2025-11-05 20:00:00'),
(9, 8, 8, '2025-11-06', '2025-11-06 18:00:00'),
(10, 9, 9, '2025-11-06', '2025-11-06 21:30:00'),
(11, 1, 10, '2025-11-07', '2025-11-07 16:00:00'),
(12, 2, 1, '2025-11-07', '2025-11-07 19:00:00');

-- Add more seats for existing screens
INSERT IGNORE INTO Seat (seat_id, screen_id, seat_number, seat_type, price) VALUES
-- Screen 1 seats
(6, 1, 'A3', 'Regular', 200.00),
(7, 1, 'A4', 'Regular', 200.00),
(8, 1, 'A5', 'Regular', 200.00),
(9, 1, 'B2', 'Premium', 300.00),
(10, 1, 'B3', 'Premium', 300.00),
(11, 1, 'C1', 'VIP', 500.00),
(12, 1, 'C2', 'VIP', 500.00),

-- Screen 2 seats
(13, 2, 'A1', 'Regular', 180.00),
(14, 2, 'A2', 'Regular', 180.00),
(15, 2, 'A3', 'Regular', 180.00),
(16, 2, 'B1', 'Premium', 280.00),
(17, 2, 'B2', 'Premium', 280.00),
(18, 2, 'C2', 'VIP', 450.00),
(19, 2, 'C3', 'VIP', 450.00),

-- Screen 3 seats
(20, 3, 'A1', 'Regular', 220.00),
(21, 3, 'A2', 'Regular', 220.00),
(22, 3, 'B1', 'Premium', 320.00),
(23, 3, 'B2', 'Premium', 320.00),
(24, 3, 'D2', 'VIP', 520.00),
(25, 3, 'D3', 'VIP', 520.00),

-- Screen 4 seats
(26, 4, 'A1', 'Regular', 250.00),
(27, 4, 'A2', 'Regular', 250.00),
(28, 4, 'B1', 'Premium', 350.00),
(29, 4, 'B2', 'Premium', 350.00),
(30, 4, 'E1', 'VIP', 550.00),

-- Screen 5 seats
(31, 5, 'A1', 'Regular', 200.00),
(32, 5, 'A2', 'Regular', 200.00),
(33, 5, 'B1', 'Premium', 300.00),
(34, 5, 'C1', 'VIP', 500.00);

-- Add more users with passwords
INSERT IGNORE INTO User (user_id, user_name, email, phone, password) VALUES
(5, 'Amit Kumar', 'amit@example.com', '9876234567', 'pass123'),
(6, 'Sneha Patel', 'sneha@example.com', '9876345678', 'pass123'),
(7, 'Vikram Singh', 'vikram@example.com', '9876456789', 'pass123'),
(8, 'Meera Reddy', 'meera@example.com', '9876567890', 'pass123'),
(9, 'Rajesh Gupta', 'rajesh@example.com', '9876678901', 'pass123'),
(10, 'Kavita Sharma', 'kavita@example.com', '9876789012', 'pass123');

-- Add more bookings
INSERT IGNORE INTO Booking (booking_id, user_id, show_id, booking_date) VALUES
(5, 5, 5, '2025-10-25 10:30:00'),
(6, 6, 6, '2025-10-25 11:00:00'),
(7, 7, 7, '2025-10-25 12:15:00'),
(8, 8, 8, '2025-10-25 14:00:00');

-- Add more tickets
INSERT IGNORE INTO Ticket (ticket_id, booking_id, seat_id) VALUES
(6, 5, 31),
(7, 5, 32),
(8, 6, 13),
(9, 7, 20),
(10, 7, 21),
(11, 8, 26),
(12, 8, 27),
(13, 8, 28);

-- Add more payments
INSERT IGNORE INTO Payment (payment_id, booking_id, amount, payment_date, payment_method, status) VALUES
(5, 5, 400.00, '2025-10-25 10:31:00', 'UPI', 'Success'),
(6, 6, 180.00, '2025-10-25 11:02:00', 'Credit Card', 'Success'),
(7, 7, 440.00, '2025-10-25 12:17:00', 'Debit Card', 'Success'),
(8, 8, 850.00, '2025-10-25 14:03:00', 'Net Banking', 'Success');

SELECT 'Database updated successfully with complete sample data!' as message;
SELECT COUNT(*) as total_movies FROM Movie;
SELECT COUNT(*) as total_shows FROM ShowTable;
SELECT COUNT(*) as total_users FROM User;
SELECT COUNT(*) as total_bookings FROM Booking;
