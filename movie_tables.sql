create database movie_ticketing;
use movie_ticketing;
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
    ReleaseDate date,
    duration INT
);

-- Create Show (price removed here)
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

-- Create User
CREATE TABLE User (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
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

-- New Ticket table instead of BookingSeat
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

show tables;

-- Insert into Theatre
INSERT INTO Theatre (theatre_name, location)
VALUES
('PVR Cinemas', 'Bangalore'),
('INOX', 'Mumbai'),
('Cinepolis', 'Delhi');

-- Insert into Screen
INSERT INTO Screen (theatre_id, screen_num, total_seats)
VALUES
(1, 1, 100),
(1, 2, 120),
(2, 1, 80),
(3, 1, 150);

-- Insert into Movie
INSERT INTO Movie (title, genre, language, ReleaseDate, duration)
VALUES
('Inception', 'Sci-Fi', 'English', '2010-07-16', 148),
('3 Idiots', 'Comedy-Drama', 'Hindi', '2009-12-25', 170),
('Bahubali', 'Action', 'Telugu', '2015-07-10', 160),
('Interstellar', 'Sci-Fi', 'English', '2014-11-07', 169);

-- Insert into ShowTable
INSERT INTO ShowTable (screen_id, movie_id, showdate, show_time)
VALUES
(1, 1, '2025-10-05', '2025-10-05 18:30:00'),
(1, 2, '2025-10-05', '2025-10-05 21:00:00'),
(2, 3, '2025-10-06', '2025-10-06 19:00:00'),
(3, 4, '2025-10-07', '2025-10-07 20:30:00');

-- Insert into Seat
INSERT INTO Seat (screen_id, seat_number, seat_type, price)
VALUES
(1, 'A1', 'Regular', 200.00),
(1, 'A2', 'Regular', 200.00),
(1, 'B1', 'Premium', 300.00),
(2, 'C1', 'VIP', 500.00),
(3, 'D1', 'Regular', 250.00);

-- Insert into User
INSERT INTO User (user_name, email, phone)
VALUES
('Rahul Mehta', 'rahul@example.com', '9876543210'),
('Ananya Sharma', 'ananya@example.com', '9876501234'),
('John Doe', 'john@example.com', '9998887776'),
('Priya Singh', 'priya@example.com', '9876123456');

-- Insert into Booking
INSERT INTO Booking (user_id, show_id, booking_date)
VALUES
(1, 1, NOW()),
(2, 2, NOW()),
(3, 3, NOW()),
(4, 4, NOW());

-- Insert into Ticket
INSERT INTO Ticket (booking_id, seat_id)
VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 5);

-- Insert into Payment
INSERT INTO Payment (booking_id, amount, payment_date, payment_method, status)
VALUES
(1, 400.00, NOW(), 'Credit Card', 'Success'),
(2, 300.00, NOW(), 'UPI', 'Success'),
(3, 500.00, NOW(), 'Debit Card', 'Pending'),
(4, 250.00, NOW(), 'Cash', 'Success');

