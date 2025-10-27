USE movie_ticketing;

-- Add password column to User table
ALTER TABLE User ADD COLUMN password VARCHAR(255) NOT NULL DEFAULT 'password123';

-- Update movie release dates to recent dates
UPDATE Movie SET ReleaseDate = '2025-10-01' WHERE movie_id = 1;
UPDATE Movie SET ReleaseDate = '2025-09-15' WHERE movie_id = 2;
UPDATE Movie SET ReleaseDate = '2025-08-20' WHERE movie_id = 3;
UPDATE Movie SET ReleaseDate = '2025-10-10' WHERE movie_id = 4;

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

SELECT 'Database updated successfully!' as message;
