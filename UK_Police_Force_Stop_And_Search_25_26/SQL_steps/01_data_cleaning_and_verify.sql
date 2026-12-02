-- ============================================================================
-- UK POLICE STOP & SEARCH (2025-2026) - IMPORT, VERIFY & CLEANING 
-- ============================================================================
-- Data Source: UK Home Office / Police UK Open Data https://data.police.uk/data/, covering 12 months of Stop and Search records across all UK police forces (September 2025 - September 2026). 
-- Due to GitHub file size limits, the consolidated master CSV is excluded from version control; all SQL cleaning, transformation, and analysis scripts are provided in this repository



-- 1. Create staging table with a basic schema ready for type casting
CREATE TABLE IF NOT EXISTS stop_and_search_raw (
	search_type TEXT,
	search_date TEXT,
	part_of_policing_operation TEXT,
	policing_operation TEXT,
	latitude NUMERIC,
	longitude NUMERIC,
	gender TEXT,
	age_range TEXT,
	self_defined_ethnicity TEXT,
	officer_defined_ethnicity TEXT,
	legislation TEXT,
	object_of_search TEXT,
	outcome TEXT,
	outcome_linked_to_object TEXT,
	removal_outer_clothing TEXT,
	police_force TEXT
);

-- Note: Master CSV (463 consolidated files) imported into stop_and_search_raw via pgAdmin Import/Export tool.

-- 2. Verify raw import row count and preview structure
SELECT COUNT(*) AS total_rows
FROM stop_and_search_raw;

SELECT *
FROM stop_and_search_raw
LIMIT 100;

-- 3. Audit boolean candidate columns before casting
SELECT DISTINCT 
	part_of_policing_operation,
	outcome_linked_to_object,
	removal_outer_clothing
FROM stop_and_search_raw;

-- 4. Audit non-null counts across columns to identify empty/nullable fields
SELECT
	COUNT(*) AS total_rows,
	COUNT(policing_operation) AS has_policing_op,
	COUNT(gender) AS has_gender,
	COUNT(age_range) AS has_age_range,
	COUNT(self_defined_ethnicity) AS has_self_ethnicity,
	COUNT(officer_defined_ethnicity) AS has_officer_ethnicity,
	COUNT(latitude) AS has_lat_coords,
	COUNT(longitude) AS has_long_coords,
	COUNT(outcome) AS has_outcome
FROM stop_and_search_raw;

-- 5. Verify min and max search_date in UK local time (Europe/London)
SELECT
	MIN((search_date::TIMESTAMPTZ AT TIME ZONE 'Europe/London')::DATE) AS earliest_date,
	MAX((search_date::TIMESTAMPTZ AT TIME ZONE 'Europe/London')::DATE) AS latest_date
FROM stop_and_search_raw;

-- 6. Build cleaned analytical table: drop empty policing_operation, cast types, and standardize text NULLs
DROP TABLE IF EXISTS stop_and_search_clean;

CREATE TABLE stop_and_search_clean AS
SELECT
	search_type,
	(search_date::TIMESTAMPTZ AT TIME ZONE 'Europe/London')::DATE AS search_date,
	police_force,
	latitude,
	longitude,
	COALESCE(gender, 'Not Stated') AS gender,
	COALESCE(age_range, 'Not Stated') AS age_range,
	COALESCE(self_defined_ethnicity, 'Not Stated') AS self_defined_ethnicity,
	COALESCE(officer_defined_ethnicity, 'Not Stated') AS officer_defined_ethnicity,
	COALESCE(legislation, 'Not Stated') AS legislation,
	COALESCE(object_of_search, 'Not Stated') AS object_of_search,
	COALESCE(outcome, 'Not Stated') AS outcome,
	part_of_policing_operation::BOOLEAN,
	outcome_linked_to_object::BOOLEAN,
	removal_outer_clothing::BOOLEAN
FROM stop_and_search_raw;

-- 7. Verify cleaned table row count and preview output
SELECT COUNT(*) AS clean_total_rows
FROM stop_and_search_clean;

SELECT *
FROM stop_and_search_clean
LIMIT 100;