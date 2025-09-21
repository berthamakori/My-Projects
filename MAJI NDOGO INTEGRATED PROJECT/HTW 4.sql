-- Ok, these are some of the things I think are worth looking at:
-- 1. How long did the survey take?
-- 2. What is the average total queue time for water?
-- 3. What is the average queue time on different days?
-- 4. How can we communicate this information efficiently?

-- 1. How long did the survey take?
-- SELECT
--     DATEDIFF(MAX(time_of_record), MIN(time_of_record)) AS survey_duration_days
-- FROM visits;

-- 2. What is the average total queue time for water?
-- SELECT 
-- AVG(NULLIF(time_in_queue, 0)) AS average_queue_time
-- FROM visits;

-- 3. What is the average queue time on different days?
-- SELECT
--     DAYNAME(time_of_record) AS day_of_the_week,
--     AVG(NULLIF(time_in_queue, 0)) AS average_queue_time
-- FROM visits
-- GROUP BY day_of_the_week
-- ORDER BY day_of_the_week;

-- 4. How can we communicate this information efficiently?
-- SELECT
--     TIME(time_of_record) AS hour_of_day,
--     AVG(NULLIF(time_in_queue, 0)) AS average_queue_time
-- FROM visits
-- GROUP BY hour_of_day
-- ORDER BY hour_of_day;
-- To format time into a specific display format, we can use TIME_FORMAT(time, format). 
-- It takes a time data field and converts it into a format like %H:00 which is easy to read. 
-- HOUR(time_of_record) gives us an integer value of the hour of the day, that won't work with TIME_FORMAT(), so we need to use TIME(time_of_record) instead.

-- To filter a row we use WHERE, but using CASE() in SELECT can filter columns. We can use a CASE() function for each day to separate the queue time column into a column for each day. 
-- Let’s begin by only focusing on Sunday. So, when a row's DAYNAME(time_of_record) is Sunday, we make that value equal to time_in_queue, and NULL for any days.
-- SELECT
-- TIME_FORMAT(TIME(time_of_record), '%H:00') AS hour_of_day,
-- DAYNAME(time_of_record),
-- CASE
-- WHEN DAYNAME(time_of_record) = 'Sunday' THEN time_in_queue
-- ELSE NULL
-- END AS Sunday
-- FROM
-- visits
-- WHERE
-- time_in_queue != 0; -- this exludes other sources with 0 queue times.

 -- 8 columns with average queue times for each hour in each day!
SELECT
TIME_FORMAT(TIME(time_of_record), '%H:00') AS hour_of_day,
-- Sunday
ROUND(AVG(
CASE
WHEN DAYNAME(time_of_record) = 'Sunday' THEN time_in_queue
ELSE NULL
END
),0) AS Sunday,
-- Monday
ROUND(AVG(
CASE
WHEN DAYNAME(time_of_record) = 'Monday' THEN time_in_queue
ELSE NULL
END
),0) AS Monday,
 -- Tuesday
    ROUND(AVG(
        CASE
            WHEN DAYNAME(time_of_record) = 'Tuesday' THEN time_in_queue
            ELSE NULL
        END
    ), 0) AS Tuesday,
    -- Wednesday
    ROUND(AVG(
        CASE
            WHEN DAYNAME(time_of_record) = 'Wednesday' THEN time_in_queue
            ELSE NULL
        END
    ), 0) AS Wednesday,
    -- Thursday
    ROUND(AVG(
        CASE
            WHEN DAYNAME(time_of_record) = 'Thursday' THEN time_in_queue
            ELSE NULL
        END
    ), 0) AS Thursday,
    -- Friday
    ROUND(AVG(
        CASE
            WHEN DAYNAME(time_of_record) = 'Friday' THEN time_in_queue
            ELSE NULL
        END
    ), 0) AS Friday,
    -- Saturday
    ROUND(AVG(
        CASE
            WHEN DAYNAME(time_of_record) = 'Saturday' THEN time_in_queue
            ELSE NULL
        END
    ), 0) AS Saturday
FROM
visits
WHERE
time_in_queue != 0 -- this excludes other sources with 0 queue times
GROUP BY
hour_of_day
ORDER BY
hour_of_day; 
-- By adding AVG() around the CASE() function, we calculate the average, but since all of the other days values are 0, we get an average for Sunday only, rounded to 0 decimals.
-- To aggregate by the hour, we can group the data by hour_of_day, and to make the table chronological, we also order by hour_of_day

 

