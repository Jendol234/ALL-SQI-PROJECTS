CREATE DATABASE squirrel_project;
USE squirrel_project;

CREATE TABLE squirrels (
    X DOUBLE,
    Y DOUBLE,
    unique_squirrel_id VARCHAR(50),
    hectare VARCHAR(10),
    shift VARCHAR(10),
    date VARCHAR(20),
    hectare_squirrel_number INT,
    age VARCHAR(20),
    primary_fur_color VARCHAR(50),
    highlight_fur_color VARCHAR(50),
    color_combination VARCHAR(100),
    color_notes TEXT,
    location VARCHAR(50),
    above_ground_measurement VARCHAR(50),
    specific_location TEXT,
    running VARCHAR(10),
    chasing VARCHAR(10),
    climbing VARCHAR(10),
    eating VARCHAR(10),
    foraging VARCHAR(10),
    other_activities TEXT,
    kuks VARCHAR(10),
    quaas VARCHAR(10),
    moans VARCHAR(10),
    tail_flags VARCHAR(10),
    tail_twitches VARCHAR(10),
    approaches VARCHAR(10),
    indifferent VARCHAR(10),
    runs_from VARCHAR(10),
    other_interactions TEXT,
    lat_long TEXT
);

UPDATE squirrels
SET running = CASE WHEN running = 'TRUE' THEN 1 ELSE 0 END;

UPDATE squirrels
SET chasing = CASE WHEN chasing = 'TRUE' THEN 1 ELSE 0 END;

UPDATE squirrels
SET climbing = CASE WHEN climbing = 'TRUE' THEN 1 ELSE 0 END;

UPDATE squirrels
SET eating = CASE WHEN eating = 'TRUE' THEN 1 ELSE 0 END;

UPDATE squirrels
SET foraging = CASE WHEN foraging = 'TRUE' THEN 1 ELSE 0 END;

ALTER TABLE squirrels ADD date_clean DATE;

UPDATE squirrels
SET age = 'Unknown'
WHERE TRIM(age) = '';

UPDATE squirrels
SET location = 'Unknown'
WHERE TRIM(location) = '';

UPDATE squirrels
SET primary_fur_color = 'Unknown'
WHERE TRIM(primary_fur_color) = '';

UPDATE squirrels
SET highlight_fur_color = 'Unknown'
WHERE TRIM(highlight_fur_color) = '';

UPDATE squirrels
SET color_notes = 'Unknown'
WHERE TRIM(color_notes) = '';

UPDATE squirrels
SET above_ground_measurement = 'Unknown'
WHERE TRIM(above_ground_measurement) = '';

UPDATE squirrels
SET specific_location = 'Unknown'
WHERE TRIM(specific_location) = '';

UPDATE squirrels
SET other_activities = 'Unknown'
WHERE TRIM(other_activities) = '';

UPDATE squirrels
SET other_interactions = 'Unknown'
WHERE TRIM(other_interactions) = '';


DESCRIBE squirrels;
ALTER TABLE squirrels 
ADD COLUMN date_clean DATE;

-- Top 10 Hectares by squirrel count
SELECT hectare, COUNT(*) AS squirrels
FROM squirrels
GROUP BY hectare
ORDER BY squirrels DESC
LIMIT 10;

-- activity Trend
SELECT shift, COUNT(*) AS running_count
FROM squirrels
WHERE running = 1
GROUP BY shift;

SELECT shift, COUNT(*) AS foraging_count
FROM squirrels
WHERE foraging = 1
GROUP BY shift;

-- Total numbers of activities
SELECT 
    SUM(running) AS total_running,
    SUM(chasing) AS total_chasing,
    SUM(climbing) AS total_climbing,
    SUM(eating) AS total_eating,
    SUM(foraging) AS total_foraging
FROM squirrels;

-- Environmental Impact Analysis
-- Time of Day vs Behavior

SELECT shift,
       AVG(running) AS avg_running,
       AVG(foraging) AS avg_foraging,
       AVG(eating) AS avg_eating
FROM squirrels
GROUP BY shift;

-- Location (Ground vs Above Ground)
SELECT location,
       COUNT(*) AS total,
       SUM(running) AS running_count,
       SUM(foraging) AS foraging_count
FROM squirrels
GROUP BY location;

-- Age vs Behavior
SELECT age,
       AVG(running) AS running_rate,
       AVG(foraging) AS foraging_rate
FROM squirrels
GROUP BY age;