-- ============================================================================
-- UK POLICE STOP & SEARCH (2025-2026) - ANALYSIS 
-- ============================================================================

-- Question 1: Which police force has the highest number of stop and search records?
-- Question 2: What is the overall breakdown of outcomes for stop and search records across all police forces and how often is the outcome linked to the original?
-- Question 3: What is the most common reason for the searches and which has the highest vs lowest arrest and outcome rates?
-- Question 4: What is the overall breakdown of stop and search records by gender, age range, and ethnicity (self-defined and officer-defined) across all police forces?
-- Question 5: How do monthly stop and search volumes fluctuate and which months have the highest vs lowest volumes across all police forces?
-- Question 6: Which legislation is most commonly used for stop and search records and how does this vary across police forces?


-- Question 1
-- Counting the amount of police_forces as total searches, grouping by police force and determining percentage total of each force
SELECT
	police_force,
	COUNT(police_force) AS Total_Searches,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 2) AS percent_of_total
FROM stop_and_search_clean
GROUP BY police_force
ORDER BY total_searches DESC;

-- =======================================================================================
-- TOP 5 Highest stop and seaches by police force
-- Metropolitan (118,980) 24.28%
-- Merseyside (59,988) 12.24%
-- Lancashire (34,255) 6.99%
-- West Midlands (27,780) 5.67%
-- West Yorkshire (21,600) 4.41%
-- =======================================================================================

-- Question 2
-- Counting the amount of searches, as a percentage too, and count how many outcomes were and linked to object by percentage. grouped by outcome to 2 decimal places
SELECT	
	outcome,
	COUNT(*) AS Total_Searches,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object,
	ROUND(SUM(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE)) OVER() * 100.0 / SUM(COUNT(*)) OVER(), 2) AS overall_linked_percent
FROM stop_and_search_clean
GROUP BY outcome
ORDER BY total_searches DESC;

-- =======================================================================================
-- TOP 3 Outcomes by total searches and percentage of linked to object 
-- "A no further action disposal" (Total: 322,960) (Percent of total: 65.90%) (Percent linked to object: 12.50%)
-- "Arrest" (Total: 73,850) (Percent of total: 15.07%) (Percent linked to object: 35.11%)
-- "Community Resolution" (Total: 52,382) (Percent of total: 10.69%) (Percent linked to object: 50.76%)
-- 21.10% of all stops and searches resulted in an outcome linked to the original object of the search
-- =======================================================================================

-- Question 3
-- Counting the most common reason for searches (3a) and which has the highest and lowest arrest (3b) and outcome (3c) rates
-- 3a
SELECT
	object_of_search,
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY object_of_search
HAVING 
	COUNT(*) >= 1000
ORDER BY arrest_rate_percent;
-- 3b
SELECT
	object_of_search,
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY object_of_search
HAVING 
	COUNT(*) >= 1000
ORDER BY total_searches DESC;

-- 3c   
SELECT
	object_of_search,
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY object_of_search
HAVING 
	COUNT(*) >= 1000
ORDER BY percent_linked_to_object DESC;


-- =======================================================================================
-- TOP 3 Reasons for searches
-- Controlled Drugs (275,253 searches (56.17%))(25.12% linked to original object)
-- Offensive Weapons (58,971 searches (12.03%))(11.80% linked to original object)
-- Not Stated (54,802 searches (11.18%))(14.65% linked to original object)
-- 11.18% of searches were not stated in the dataset (whether this was omitted due to police powers or specific base schema issues)
-- Highest arrest rate = Stolen Goods (24.32%)
-- Lowest arrest rate = Fireworks (2.86%)
-- Highest linked to object = Detailed object of search unavailable (41.89%)
-- Lowest linked to object = Offensive weapons (11.80%)
-- =======================================================================================

-- Question 4
-- Counting the stop and search records by gender(4a), age range(4b), and ethnicity(4c & 4d)
-- 4a
SELECT
	gender,
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY gender
ORDER BY total_searches DESC;

-- 4b
SELECT
	age_range,
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY age_range
ORDER BY age_range DESC;

-- 4c
SELECT
	officer_defined_ethnicity, 
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY officer_defined_ethnicity 
ORDER BY total_searches DESC;

-- 4d
SELECT
	self_defined_ethnicity, 
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY self_defined_ethnicity 
ORDER BY total_searches DESC;

-- =======================================================================================
-- Gender (4a):
-- Male - 383,191 (78.19%) with arrest rate of (15.74%)
-- Female - 56,007 (11.43%) with arrest rate of (12%)
-- Other - 21,315 (4.35%) with arrest rate of (9.42%)
-- Not Stated - 29,550 (6.03%) with arrest rate of (16.21%)

-- Age Range (4b):
-- Over 34: 136,634 (27.88%) with an arrest rate of (18.72%)
-- 25-34: 100,313 (20.47%) with an arrest rate of (18.48%)
-- 18-24: 115,396 (23.55%) with an arrest rate of (14.20%)
-- 10-17: 76,196 (15.55%) with an arrest rate of (9.91%)
-- Under 10: 320 (0.07%) with an arrest rate of (9.06%)
-- Not Stated: 61,204 (12.49%) with an arrest rate of (9.43%)

-- Officer's Ethnicity (4c):
-- White: 292,867 (59.76%) with an arrest rate of (14.79%)
-- Black: 78,478 (16.01%) with an arrest rate of (16.56%)
-- Asian: 53,982 (11.02%) with an arrest rate of (14.27%)
-- Mixed: 2257 (0.46%) with an arrest rate of (17.28%)
-- Other: 15,825 (3.23%) with an arrest rate of (14.72%)
-- Not Stated: 46,654 (9.52%) with an arrest rate of (15.25%)

-- Top 5 Self Defined Ethnicity (4d):
-- White - English/Welsh/Scottish/Northern Irish/British: 230,262 (46.99%) with an arrest rate of (13.86%)
-- Other ethnic group - Not stated: 69,461 (14.17%) with an arrest rate of (12.05%)
-- Not Stated: 45,266 (9.24%) with an arrest rate of (15.84%)
-- White - Any other White background: 26,663 (5.44%) with an arrest rate of (22.02%)
-- Black/African/Caribbean/Black British - Any other Black/African/Caribbean background: 20,116 (4.10%) with an arrest rate of (16.92%)
-- =======================================================================================

-- Question 5
-- -- Separating months from the dates and comparing the volumes and calculating the highest and lowest volumes
SELECT
	DATE_TRUNC('month', search_date):: DATE AS search_month,
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY search_month
ORDER BY search_month ASC;

-- =======================================================================================
-- Month (year) and total searches with arrest rate
-- September (25) - 38,831 (7.92%) with an arrest rate of (14.49%)
-- October (25) - 44,336 (9.05%) with an arrest rate of (13.70%)
-- November (25) - 42,948 (8.76%) with an arrest rate of (15.05%)
-- December (25) - 40,601 (8.28%) with an arrest rate of (15.39%)
-- January (26) - 42,599 (8.69%) with an arrest rate of (15.75%)
-- February (26) - 39,250 (8.01%) with an arrest rate of (15.72%)
-- March (26) - 31,425 (6.41%) with an arrest rate of (14.71%)
-- April (26) - 46,165 (9.42%) with an arrest rate of (15.17%)
-- May (26) - 41,390 (8.45%) with an arrest rate of (15.09%)
-- June (26) - 39,310 (8.02%) with an arrest rate of (15.64%)
-- July (26) - 36,632 (7.47%) with an arrest rate of (16.41%)
-- August (26) - 24,435 (4.99%) with an arrest rate of (13.95%) 
-- September (26) - 22,129 (4.52%) with an arrest rate of (14.07%)

-- The highest volume month: April (26) - 46,165 (9.42%)
-- The lowest volume month: September (26) - 22,129 (4.52%)
-- =======================================================================================

-- Question 6
-- Identifying the most common legislation used (6a) and partitioned by police force (6b)
-- 6a
SELECT
	legislation,
	COUNT(*) AS total_searches,
	ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(), 2) AS percent_of_total,
	ROUND(COUNT(*) FILTER (WHERE outcome = 'Arrest') * 100.0 / COUNT(*), 2) AS arrest_rate_percent,
	ROUND(COUNT(*) FILTER (WHERE outcome_linked_to_object = TRUE) * 100.0 / COUNT(*), 2) AS percent_linked_to_object
FROM stop_and_search_clean
GROUP BY legislation
ORDER BY total_searches DESC;

-- 6b
SELECT
    police_force,
    legislation,
    COUNT(*) AS total_searches,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY police_force), 2) AS percent_within_force
FROM stop_and_search_clean
GROUP BY police_force, legislation
ORDER BY police_force ASC, total_searches DESC;

-- =======================================================================================
-- TOP 5 Legislations used and their total searches with arrest rates
-- Misuse of Drugs Act 1971 (section 23): 303,078 (61.84) with the arrest rate of (13.13%)
-- Police and Criminal Evidence Act 1984 (section 1): 160,657 (32.78) with the arrest rate of (19.87%)
-- Not Stated: 19,059 (3.89) with the arrest rate of (7.10%)
-- Criminal Justice and Public Order Act 1994 (section 60): 3301 (0.67) with the arrest rate of (2.82%)
-- Firearms Act 1968 (section 47): 2931 (0.60) with the arrest rate of (20.81%)

-- All forces except Dyfed Powys and Warwickshire mostly used legislation: Misuse of Drugs Act 1971 (section 23) (39 out of 41 police forces)
-- Dyfed Powys - Not Stated
-- Warwickshire - Police and Criminal Evidence Act 1984 (section 1)
-- =======================================================================================