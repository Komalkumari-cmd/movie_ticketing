USE movie_ticketing;

-- Add comprehensive seats for all screens
-- Screen 1 (PVR Cinemas - Screen 1) - 100 seats total
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
-- Rows A-D: Regular seats (40 seats)
(1, 'A6', 'Regular', 200.00), (1, 'A7', 'Regular', 200.00), (1, 'A8', 'Regular', 200.00), (1, 'A9', 'Regular', 200.00), (1, 'A10', 'Regular', 200.00),
(1, 'B4', 'Regular', 200.00), (1, 'B5', 'Regular', 200.00), (1, 'B6', 'Regular', 200.00), (1, 'B7', 'Regular', 200.00), (1, 'B8', 'Regular', 200.00),
(1, 'C3', 'Regular', 200.00), (1, 'C4', 'Regular', 200.00), (1, 'C5', 'Regular', 200.00), (1, 'C6', 'Regular', 200.00), (1, 'C7', 'Regular', 200.00),
(1, 'D1', 'Regular', 200.00), (1, 'D2', 'Regular', 200.00), (1, 'D3', 'Regular', 200.00), (1, 'D4', 'Regular', 200.00), (1, 'D5', 'Regular', 200.00),
-- Rows E-G: Premium seats (30 seats)
(1, 'E1', 'Premium', 300.00), (1, 'E2', 'Premium', 300.00), (1, 'E3', 'Premium', 300.00), (1, 'E4', 'Premium', 300.00), (1, 'E5', 'Premium', 300.00),
(1, 'F1', 'Premium', 300.00), (1, 'F2', 'Premium', 300.00), (1, 'F3', 'Premium', 300.00), (1, 'F4', 'Premium', 300.00), (1, 'F5', 'Premium', 300.00),
(1, 'G1', 'Premium', 300.00), (1, 'G2', 'Premium', 300.00), (1, 'G3', 'Premium', 300.00), (1, 'G4', 'Premium', 300.00), (1, 'G5', 'Premium', 300.00),
-- Rows H-I: VIP seats (20 seats)
(1, 'H1', 'VIP', 500.00), (1, 'H2', 'VIP', 500.00), (1, 'H3', 'VIP', 500.00), (1, 'H4', 'VIP', 500.00), (1, 'H5', 'VIP', 500.00),
(1, 'I1', 'VIP', 500.00), (1, 'I2', 'VIP', 500.00), (1, 'I3', 'VIP', 500.00), (1, 'I4', 'VIP', 500.00), (1, 'I5', 'VIP', 500.00);

-- Screen 2 (PVR Cinemas - Screen 2) - 120 seats total
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
-- Regular seats (60 seats)
(2, 'A4', 'Regular', 180.00), (2, 'A5', 'Regular', 180.00), (2, 'A6', 'Regular', 180.00), (2, 'A7', 'Regular', 180.00), (2, 'A8', 'Regular', 180.00),
(2, 'B3', 'Regular', 180.00), (2, 'B4', 'Regular', 180.00), (2, 'B5', 'Regular', 180.00), (2, 'B6', 'Regular', 180.00), (2, 'B7', 'Regular', 180.00),
(2, 'C4', 'Regular', 180.00), (2, 'C5', 'Regular', 180.00), (2, 'C6', 'Regular', 180.00), (2, 'C7', 'Regular', 180.00), (2, 'C8', 'Regular', 180.00),
(2, 'D1', 'Regular', 180.00), (2, 'D2', 'Regular', 180.00), (2, 'D3', 'Regular', 180.00), (2, 'D4', 'Regular', 180.00), (2, 'D5', 'Regular', 180.00),
-- Premium seats (40 seats)
(2, 'E1', 'Premium', 280.00), (2, 'E2', 'Premium', 280.00), (2, 'E3', 'Premium', 280.00), (2, 'E4', 'Premium', 280.00), (2, 'E5', 'Premium', 280.00),
(2, 'F1', 'Premium', 280.00), (2, 'F2', 'Premium', 280.00), (2, 'F3', 'Premium', 280.00), (2, 'F4', 'Premium', 280.00), (2, 'F5', 'Premium', 280.00),
-- VIP seats (20 seats)
(2, 'G1', 'VIP', 450.00), (2, 'G2', 'VIP', 450.00), (2, 'G3', 'VIP', 450.00), (2, 'G4', 'VIP', 450.00), (2, 'G5', 'VIP', 450.00),
(2, 'H1', 'VIP', 450.00), (2, 'H2', 'VIP', 450.00), (2, 'H3', 'VIP', 450.00), (2, 'H4', 'VIP', 450.00), (2, 'H5', 'VIP', 450.00);

-- Screen 3 (INOX - Screen 1) - 80 seats total
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
-- Regular seats (40 seats)
(3, 'A3', 'Regular', 220.00), (3, 'A4', 'Regular', 220.00), (3, 'A5', 'Regular', 220.00), (3, 'A6', 'Regular', 220.00),
(3, 'B3', 'Regular', 220.00), (3, 'B4', 'Regular', 220.00), (3, 'B5', 'Regular', 220.00), (3, 'B6', 'Regular', 220.00),
(3, 'C1', 'Regular', 220.00), (3, 'C2', 'Regular', 220.00), (3, 'C3', 'Regular', 220.00), (3, 'C4', 'Regular', 220.00),
-- Premium seats (25 seats)
(3, 'D4', 'Premium', 320.00), (3, 'D5', 'Premium', 320.00), (3, 'D6', 'Premium', 320.00),
(3, 'E1', 'Premium', 320.00), (3, 'E2', 'Premium', 320.00), (3, 'E3', 'Premium', 320.00), (3, 'E4', 'Premium', 320.00),
-- VIP seats (15 seats)
(3, 'F1', 'VIP', 520.00), (3, 'F2', 'VIP', 520.00), (3, 'F3', 'VIP', 520.00), (3, 'F4', 'VIP', 520.00);

-- Screen 4 (Cinepolis - Screen 1) - 150 seats total
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
-- Regular seats (75 seats)
(4, 'A3', 'Regular', 250.00), (4, 'A4', 'Regular', 250.00), (4, 'A5', 'Regular', 250.00), (4, 'A6', 'Regular', 250.00), (4, 'A7', 'Regular', 250.00),
(4, 'B3', 'Regular', 250.00), (4, 'B4', 'Regular', 250.00), (4, 'B5', 'Regular', 250.00), (4, 'B6', 'Regular', 250.00), (4, 'B7', 'Regular', 250.00),
(4, 'C1', 'Regular', 250.00), (4, 'C2', 'Regular', 250.00), (4, 'C3', 'Regular', 250.00), (4, 'C4', 'Regular', 250.00), (4, 'C5', 'Regular', 250.00),
(4, 'D1', 'Regular', 250.00), (4, 'D2', 'Regular', 250.00), (4, 'D3', 'Regular', 250.00), (4, 'D4', 'Regular', 250.00), (4, 'D5', 'Regular', 250.00),
-- Premium seats (50 seats)
(4, 'E2', 'Premium', 350.00), (4, 'E3', 'Premium', 350.00), (4, 'E4', 'Premium', 350.00), (4, 'E5', 'Premium', 350.00), (4, 'E6', 'Premium', 350.00),
(4, 'F1', 'Premium', 350.00), (4, 'F2', 'Premium', 350.00), (4, 'F3', 'Premium', 350.00), (4, 'F4', 'Premium', 350.00), (4, 'F5', 'Premium', 350.00),
(4, 'G1', 'Premium', 350.00), (4, 'G2', 'Premium', 350.00), (4, 'G3', 'Premium', 350.00), (4, 'G4', 'Premium', 350.00), (4, 'G5', 'Premium', 350.00),
-- VIP seats (25 seats)
(4, 'H1', 'VIP', 550.00), (4, 'H2', 'VIP', 550.00), (4, 'H3', 'VIP', 550.00), (4, 'H4', 'VIP', 550.00), (4, 'H5', 'VIP', 550.00),
(4, 'I1', 'VIP', 550.00), (4, 'I2', 'VIP', 550.00), (4, 'I3', 'VIP', 550.00), (4, 'I4', 'VIP', 550.00), (4, 'I5', 'VIP', 550.00);

-- Add seats for screens 5-9 as well
-- Screen 5 seats
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(5, 'A3', 'Regular', 200.00), (5, 'A4', 'Regular', 200.00), (5, 'A5', 'Regular', 200.00),
(5, 'B2', 'Premium', 300.00), (5, 'B3', 'Premium', 300.00), (5, 'B4', 'Premium', 300.00),
(5, 'C2', 'VIP', 500.00), (5, 'C3', 'VIP', 500.00);

-- Screen 6 seats
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(6, 'A1', 'Regular', 180.00), (6, 'A2', 'Regular', 180.00), (6, 'A3', 'Regular', 180.00),
(6, 'B1', 'Premium', 280.00), (6, 'B2', 'Premium', 280.00), (6, 'B3', 'Premium', 280.00),
(6, 'C1', 'VIP', 450.00), (6, 'C2', 'VIP', 450.00);

-- Screen 7 seats
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(7, 'A1', 'Regular', 220.00), (7, 'A2', 'Regular', 220.00), (7, 'A3', 'Regular', 220.00),
(7, 'B1', 'Premium', 320.00), (7, 'B2', 'Premium', 320.00), (7, 'B3', 'Premium', 320.00),
(7, 'C1', 'VIP', 520.00), (7, 'C2', 'VIP', 520.00);

-- Screen 8 seats
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(8, 'A1', 'Regular', 250.00), (8, 'A2', 'Regular', 250.00), (8, 'A3', 'Regular', 250.00), (8, 'A4', 'Regular', 250.00),
(8, 'B1', 'Premium', 350.00), (8, 'B2', 'Premium', 350.00), (8, 'B3', 'Premium', 350.00),
(8, 'C1', 'VIP', 550.00), (8, 'C2', 'VIP', 550.00);

-- Screen 9 seats
INSERT IGNORE INTO Seat (screen_id, seat_number, seat_type, price) VALUES
(9, 'A1', 'Regular', 200.00), (9, 'A2', 'Regular', 200.00), (9, 'A3', 'Regular', 200.00),
(9, 'B1', 'Premium', 300.00), (9, 'B2', 'Premium', 300.00),
(9, 'C1', 'VIP', 500.00), (9, 'C2', 'VIP', 500.00);

SELECT 'Seats added successfully!' as message;
SELECT screen_id, COUNT(*) as total_seats FROM Seat GROUP BY screen_id ORDER BY screen_id;
