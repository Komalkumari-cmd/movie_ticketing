USE movie_ticketing;

-- Update show dates to future dates
UPDATE ShowTable SET 
    showdate = '2025-11-01', 
    show_time = '2025-11-01 18:30:00' 
WHERE show_id = 1;

UPDATE ShowTable SET 
    showdate = '2025-11-01', 
    show_time = '2025-11-01 21:00:00' 
WHERE show_id = 2;

UPDATE ShowTable SET 
    showdate = '2025-11-02', 
    show_time = '2025-11-02 19:00:00' 
WHERE show_id = 3;

UPDATE ShowTable SET 
    showdate = '2025-11-03', 
    show_time = '2025-11-03 20:30:00' 
WHERE show_id = 4;

SELECT 'Shows updated successfully!' as message;
