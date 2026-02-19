-- ============================================
-- STEP 2: CREATE OPTIMIZED INDEXES
-- Purpose: Add indexes for 3-table JOIN
-- Tables: Booking, Ticket, Seat
-- ============================================

USE movie_ticketing;

SELECT 'PHASE 2: CREATING OPTIMIZED INDEXES' AS Status;
SELECT 'Building indexes for: Booking - Ticket - Seat JOIN' AS Info;
SELECT '' AS '';

-- ============================================
-- INDEX 1: BOOKING TABLE - NON-CLUSTERED
-- ============================================

SELECT '====================================================' AS '';
SELECT 'INDEX 1: Booking Table Optimization' AS '';
SELECT '====================================================' AS '';

CREATE INDEX idx_booking_user_date 
ON Booking(user_id, booking_date DESC);

SELECT 'Created: idx_booking_user_date' AS Status;
SELECT 'Covers: WHERE conditions on user_id and ORDER BY booking_date' AS Purpose;
SELECT '' AS '';

-- ============================================
-- INDEX 2: TICKET TABLE - COMPOSITE INDEX
-- ============================================

SELECT '====================================================' AS '';
SELECT 'INDEX 2: Ticket Table Optimization' AS '';
SELECT '====================================================' AS '';

CREATE INDEX idx_ticket_booking_seat 
ON Ticket(booking_id, seat_id);

SELECT 'Created: idx_ticket_booking_seat' AS Status;
SELECT 'Covers: ON b.booking_id = t.booking_id AND t.seat_id columns' AS Purpose;
SELECT '' AS '';

-- ============================================
-- INDEX 3: SEAT TABLE - COVERING INDEX
-- ============================================

SELECT '====================================================' AS '';
SELECT 'INDEX 3: Seat Table Optimization (Covering)' AS '';
SELECT '====================================================' AS '';

CREATE INDEX idx_seat_covering 
ON Seat(seat_id, seat_number, seat_type, price, screen_id);

SELECT 'Created: idx_seat_covering' AS Status;
SELECT 'Covers: ON t.seat_id = s.seat_id + SELECT columns' AS Purpose;
SELECT 'Type: COVERING INDEX (includes all columns needed)' AS Type;
SELECT '' AS '';

-- ============================================
-- INDEX 4: BOOKING SHOW JOIN OPTIMIZATION
-- ============================================

SELECT '====================================================' AS '';
SELECT 'INDEX 4: Booking-Show Relationship' AS '';
SELECT '====================================================' AS '';

CREATE INDEX idx_booking_show_id 
ON Booking(show_id, booking_id);

SELECT 'Created: idx_booking_show_id' AS Status;
SELECT 'Covers: ON b.show_id = st.show_id joins' AS Purpose;
SELECT '' AS '';

-- ============================================
-- UPDATE TABLE STATISTICS
-- ============================================

SELECT '====================================================' AS '';
SELECT 'ANALYZING TABLES' AS '';
SELECT '====================================================' AS '';

ANALYZE TABLE Booking;
ANALYZE TABLE Ticket;
ANALYZE TABLE Seat;

SELECT 'Table statistics updated' AS Status;
SELECT '' AS '';

-- ============================================
-- VERIFY INDEXES CREATED
-- ============================================

SELECT '====================================================' AS '';
SELECT 'VERIFYING INDEXES CREATED' AS '';
SELECT '====================================================' AS '';

SELECT 
    TABLE_NAME,
    INDEX_NAME,
    GROUP_CONCAT(COLUMN_NAME ORDER BY SEQ_IN_INDEX SEPARATOR ', ') AS Index_Columns,
    CASE WHEN NON_UNIQUE = 1 THEN 'Non-Unique' ELSE 'Unique' END AS Index_Type
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'movie_ticketing'
  AND TABLE_NAME IN ('Booking', 'Ticket', 'Seat')
  AND INDEX_NAME LIKE 'idx_%'
GROUP BY TABLE_NAME, INDEX_NAME, NON_UNIQUE
ORDER BY TABLE_NAME, INDEX_NAME;

SELECT '' AS '';

-- ============================================
-- FINAL STATUS
-- ============================================

SELECT '====================================================' AS '';
SELECT 'INDEX CREATION COMPLETE!' AS '';
SELECT '====================================================' AS '';
SELECT 'Indexes created:' AS Summary;
SELECT '  1. idx_booking_user_date' AS Index_1;
SELECT '  2. idx_ticket_booking_seat' AS Index_2;
SELECT '  3. idx_seat_covering' AS Index_3;
SELECT '  4. idx_booking_show_id' AS Index_4;
SELECT '' AS '';
SELECT 'NEXT STEP: Run step3_test_with_indexes_FIXED.sql' AS Next;
SELECT '====================================================' AS '';