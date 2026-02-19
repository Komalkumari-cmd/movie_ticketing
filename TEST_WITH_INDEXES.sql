-- ============================================
-- STEP 3: TEST WITH INDEXES & COMPARE RESULTS
-- Purpose: Run same query and measure improvements
-- ============================================

USE movie_ticketing;

SELECT 'PHASE 3: TESTING WITH INDEXES' AS Status;
SELECT 'Running same 3-table JOIN with optimized indexes' AS Info;
SELECT '' AS '';

-- ============================================
-- SECTION 1: CREATE AFTER-METRICS TABLE
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 1: CREATING AFTER-INDEX METRICS' AS '';
SELECT '====================================================' AS '';

DROP TABLE IF EXISTS after_index_metrics;
CREATE TABLE after_index_metrics (
    metric_id INT AUTO_INCREMENT PRIMARY KEY,
    metric_name VARCHAR(150),
    metric_value BIGINT,
    metric_type VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT 'Table created: after_index_metrics' AS Status;
SELECT '' AS '';

-- ============================================
-- SECTION 2: RESET STATISTICS
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 2: RESETTING PERFORMANCE COUNTERS' AS '';
SELECT '====================================================' AS '';

FLUSH STATUS;
SELECT 'Performance counters reset' AS Status;
SELECT '' AS '';

-- ============================================
-- SECTION 3: SHOW INDEXES NOW AVAILABLE
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 3: AVAILABLE INDEXES' AS '';
SELECT '====================================================' AS '';

SELECT 
    TABLE_NAME,
    INDEX_NAME,
    GROUP_CONCAT(COLUMN_NAME ORDER BY SEQ_IN_INDEX SEPARATOR ', ') AS Columns
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'movie_ticketing'
  AND TABLE_NAME IN ('Booking', 'Ticket', 'Seat')
GROUP BY TABLE_NAME, INDEX_NAME
ORDER BY TABLE_NAME, INDEX_NAME;

SELECT '' AS '';

-- ============================================
-- SECTION 4: NEW EXPLAIN PLAN WITH INDEXES
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 4: EXPLAIN PLAN (WITH INDEXES)' AS '';
SELECT '====================================================' AS '';
SELECT 'Notice: key column should now show idx_* indexes' AS Note;
SELECT 'Notice: rows column should be much smaller' AS Note_2;
SELECT 'Notice: type should be ref/eq_ref (not ALL)' AS Note_3;
SELECT '' AS '';

EXPLAIN FORMAT=TRADITIONAL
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

SELECT '' AS '';

-- ============================================
-- SECTION 5: ENABLE PROFILING & RUN QUERY
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 5: RUNNING QUERY WITH INDEXES' AS '';
SELECT '====================================================' AS '';

SET profiling = 1;

SELECT 'Query executing with indexes...' AS Status;
SELECT b.booking_id,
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

SELECT 'Query completed with indexes' AS Status;
SELECT '' AS '';

-- ============================================
-- SECTION 6: PROFILING RESULTS
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 6: QUERY PROFILING (WITH INDEXES)' AS '';
SELECT '====================================================' AS '';

SHOW PROFILES;

SELECT '' AS '';
SELECT 'Query 1 Detailed Breakdown:' AS Info;
SHOW PROFILE FOR QUERY 1;

SELECT '' AS '';

-- ============================================
-- SECTION 7: BLOCK I/O WITH INDEXES
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 7: BLOCK I/O WITH INDEXES' AS '';
SELECT '====================================================' AS '';

SHOW PROFILE BLOCK IO FOR QUERY 1;

SELECT '' AS '';

-- ============================================
-- SECTION 8: CPU WITH INDEXES
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 8: CPU USAGE (WITH INDEXES)' AS '';
SELECT '====================================================' AS '';

SHOW PROFILE CPU FOR QUERY 1;

SELECT '' AS '';

-- ============================================
-- SECTION 9: CAPTURE HANDLER STATS
-- ============================================

SELECT '====================================================' AS '';
SELECT 'SECTION 9: HANDLER COUNTERS (WITH INDEXES)' AS '';
SELECT '====================================================' AS '';

INSERT INTO after_index_metrics (metric_name, metric_value, metric_type)
SELECT 'Handler_read_first', VARIABLE_VALUE, 'Handler'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Handler_read_first'
UNION ALL
SELECT 'Handler_read_key', VARIABLE_VALUE, 'Handler'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Handler_read_key'
UNION ALL
SELECT 'Handler_read_next', VARIABLE_VALUE, 'Handler'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Handler_read_next'
UNION ALL
SELECT 'Handler_read_prev', VARIABLE_VALUE, 'Handler'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Handler_read_prev'
UNION ALL
SELECT 'Handler_read_rnd', VARIABLE_VALUE, 'Handler'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Handler_read_rnd'
UNION ALL
SELECT 'Handler_read_rnd_next', VARIABLE_VALUE, 'Handler'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Handler_read_rnd_next'
UNION ALL
SELECT 'Innodb_buffer_pool_read_requests', VARIABLE_VALUE, 'InnoDB'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_read_requests'
UNION ALL
SELECT 'Innodb_buffer_pool_reads', VARIABLE_VALUE, 'InnoDB'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Innodb_buffer_pool_reads'
UNION ALL
SELECT 'Innodb_rows_read', VARIABLE_VALUE, 'InnoDB'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Innodb_rows_read'
UNION ALL
SELECT 'Innodb_rows_inserted', VARIABLE_VALUE, 'InnoDB'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Innodb_rows_inserted'
UNION ALL
SELECT 'Innodb_rows_updated', VARIABLE_VALUE, 'InnoDB'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Innodb_rows_updated'
UNION ALL
SELECT 'Innodb_rows_deleted', VARIABLE_VALUE, 'InnoDB'
FROM performance_schema.session_status WHERE VARIABLE_NAME = 'Innodb_rows_deleted';

SELECT * FROM after_index_metrics
WHERE metric_type IN ('Handler', 'InnoDB')
ORDER BY metric_type, metric_name;

SELECT '' AS '';

-- ============================================
-- SECTION 10: DETAILED COMPARISON
-- ============================================

SELECT '====================================================' AS '';
SELECT 'BEFORE vs AFTER - DETAILED COMPARISON' AS '';
SELECT '====================================================' AS '';

SELECT 
    b.metric_name AS Metric,
    b.metric_value AS Before_Value,
    a.metric_value AS After_Value,
    (b.metric_value - a.metric_value) AS Difference,
    CASE 
        WHEN b.metric_value = 0 THEN 'N/A'
        ELSE CONCAT(
            ROUND(
                ((b.metric_value - a.metric_value) / b.metric_value) * 100, 
                1
            ),
            '%'
        )
    END AS Improvement_Percent,
    CASE 
        WHEN b.metric_name = 'Handler_read_key' AND a.metric_value > b.metric_value 
            THEN 'GOOD - MORE index reads'
        WHEN b.metric_name = 'Handler_read_rnd_next' AND a.metric_value < b.metric_value 
            THEN 'EXCELLENT - LESS table scans'
        WHEN b.metric_name = 'Innodb_rows_read' AND a.metric_value < b.metric_value 
            THEN 'EXCELLENT - FEWER rows read'
        WHEN b.metric_name = 'Innodb_buffer_pool_reads' AND a.metric_value <= b.metric_value 
            THEN 'EXCELLENT - LESS disk I/O'
        WHEN a.metric_value = b.metric_value 
            THEN 'No change'
        WHEN a.metric_value > b.metric_value 
            THEN 'Increased (check this)'
        ELSE 'Improved'
    END AS Assessment
FROM baseline_join_metrics b
INNER JOIN after_index_metrics a ON b.metric_name = a.metric_name
ORDER BY 
    CASE 
        WHEN b.metric_name IN ('Handler_read_key', 'Handler_read_rnd_next', 'Innodb_rows_read', 'Innodb_buffer_pool_reads') 
        THEN 1 ELSE 2 
    END,
    ABS(b.metric_value - a.metric_value) DESC;

SELECT '' AS '';

-- ============================================
-- SECTION 11: SUMMARY REPORT
-- ============================================

SELECT '====================================================' AS '';
SELECT 'OPTIMIZATION ANALYSIS COMPLETE!' AS '';
SELECT '====================================================' AS '';

SELECT 'Key Improvements:' AS Summary_Title;
SELECT '' AS '';

SELECT '1. Index Usage:' AS Point_1;
SELECT '   - Check Handler_read_key column in comparison above' AS Detail_1a;
SELECT '   - Higher value = More index usage = GOOD' AS Detail_1b;

SELECT '' AS '';
SELECT '2. Table Scans Reduction:' AS Point_2;
SELECT '   - Check Handler_read_rnd_next in comparison above' AS Detail_2a;
SELECT '   - Lower value = Fewer full table scans = EXCELLENT' AS Detail_2b;

SELECT '' AS '';
SELECT '3. Rows Read Reduction:' AS Point_3;
SELECT '   - Check Innodb_rows_read in comparison above' AS Detail_3a;
SELECT '   - Lower value = Query efficiency improved = EXCELLENT' AS Detail_3b;

SELECT '' AS '';
SELECT '4. Disk I/O Reduction:' AS Point_4;
SELECT '   - Check Innodb_buffer_pool_reads in comparison above' AS Detail_4a;
SELECT '   - Lower value = Less disk access = EXCELLENT' AS Detail_4b;

SELECT '' AS '';
SELECT '====================================================' AS '';
SELECT 'Indexes Status:' AS Index_Status;
SELECT '  - idx_booking_user_date (Booking table)' AS Index_1;
SELECT '  - idx_ticket_booking_seat (Ticket table)' AS Index_2;
SELECT '  - idx_seat_covering (Seat table)' AS Index_3;
SELECT '  - idx_booking_show_id (Booking table)' AS Index_4;
SELECT '====================================================' AS '';

SELECT '' AS '';
SELECT 'RESULTS INTERPRETATION:' AS Next_Title;
SELECT 'If improvements are visible in the comparison table above:' AS Explanation;
SELECT '  - Your indexes are working!' AS Result_1;
SELECT '  - JOIN queries will be much faster' AS Result_2;
SELECT '  - Database I/O operations reduced significantly' AS Result_3;
SELECT '' AS '';

SET profiling = 0;

SELECT 'ANALYSIS COMPLETE - All data saved in comparison tables' AS Final_Status;