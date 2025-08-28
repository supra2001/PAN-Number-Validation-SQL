CREATE TABLE pan_card
(pan_num TEXT);

SELECT * FROM pan_card;

SELECT COUNT(*) FROM pan_card;

-- -- -- -- --  DATA CLEANING -- -- -- -- -- 

-- Identify missing values
SELECT * FROM pan_card 
WHERE pan_num IS NOT NULL;

-- Checking Duplicates
SELECT pan_num, COUNT(pan_num) 
FROM pan_card 
GROUP BY pan_num
HAVING COUNT(pan_num)>1;

-- Handling leading/trailing spaces
SELECT * 
FROM pan_card
WHERE pan_num <> TRIM(pan_num);

-- Checking for correct letter case
SELECT * 
FROM pan_card
WHERE pan_num <> UPPER(pan_num);

-- Cleaned PAN Numbers
SELECT DISTINCT UPPER(pan_num) AS cleaned_pan_num
FROM pan_card 
WHERE pan_num IS NOT NULL
AND trim(pan_num) <> '';

-- -- -- -- -- DATA VALIDATION -- -- -- -- --

-- Function to check if the adjacent characters are same.
CREATE OR REPLACE FUNCTION check_adjacent_characters(p_str VARCHAR)
RETURNS BOOLEAN
LANGUAGE plpgsql
AS $$
BEGIN
     FOR i IN 1 .. (LENGTH(p_str) - 1) 
	 LOOP
         IF SUBSTRING(p_str, i, 1) = SUBSTRING(p_str, i+1, 1) 
		 THEN
             RETURN TRUE;
         END IF;
     END LOOP;
     RETURN FALSE;
END;
$$;                 -- this ends the CREATE FUNCTION statement


-- Function to Check if sequential characters are used.
CREATE OR REPLACE FUNCTION check_sequential_characters(p_str VARCHAR)
RETURNS BOOLEAN
LANGUAGE plpgsql
AS $$
BEGIN
     FOR i IN 1 .. (LENGTH(p_str) - 1) 
	 LOOP
        IF ASCII(SUBSTRING(p_str, i+1, 1)) - ASCII(SUBSTRING(p_str, i, 1)) <> 1
		THEN
			RETURN FALSE; -- string does not form the sequence
		END IF;
     END LOOP;
     RETURN TRUE;  -- the string is forming a sequence
END;
$$;

-- Regular expression to validate the pattern or structure of PAN Numbers -- AAAAA1234A
SELECT *
FROM PAN_CARD
WHERE pan_num ~ '^[A-Z]{5}[0-9]{4}[A-Z]$';

-- Valid and Invalid PAN Categerization
CREATE OR REPLACE VIEW valid_invalid_pans
AS
WITH cte_cleaned_pan AS
		(SELECT DISTINCT UPPER(pan_num) AS pan_num
		FROM pan_card 
		WHERE pan_num IS NOT NULL
		AND trim(pan_num) <> ''),
	 cte_valid_pan AS
		(SELECT * 
		FROM cte_cleaned_pan
		WHERE check_adjacent_characters(pan_num) = FALSE
		AND  check_adjacent_characters(SUBSTRING(pan_num, 1, 5)) = FALSE
		AND  check_adjacent_characters(SUBSTRING(pan_num, 6, 4)) = FALSE
		AND  pan_num ~ '^[A-Z]{5}[0-9]{4}[A-Z]$')  
SELECT cln.pan_num,
CASE 
	WHEN vld.pan_num IS NOT NULL
		THEN 'Valid PAN'
	ELSE 'Invalid PAN'
END AS status
FROM cte_cleaned_pan cln 
LEFT JOIN cte_valid_pan vld
ON vld.pan_num = cln.pan_num;

-- Summary Report
WITH cte AS
	(SELECT 
		(SELECT COUNT(*) FROM pan_card) AS total_processed_records,
		COUNT(*) FILTER (WHERE status='Valid PAN') AS total_valid_pans,
		COUNT(*) FILTER(WHERE status='Invalid PAN') AS total_invalid_pans
	 FROM valid_invalid_pans)
SELECT total_processed_records, total_valid_pans,total_invalid_pans,
(total_processed_records-(total_valid_pans+total_invalid_pans)) AS total_missing_pans
FROM cte;