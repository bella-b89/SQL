SELECT *
FROM players;
SELECT *
FROM salaries

-- PART III: PLAYER CAREER ANALYSIS
-- 1. View the players table and find the number of players in the table
SELECT count(playerid) AS total_player_numbers
FROM players;
-- 2. For each player, calculate their age at their first game, their last game, and their career length (all in years). 
-- Sort from longest career to shortest career.
SELECT namegiven, debut, finalgame,
		CONCAT(birthyear,"-", birthmonth,"-", birthday) AS birthdate,
		TIMESTAMPDIFF(YEAR, CONCAT(birthyear,"-", birthmonth,"-", birthday), debut) AS deut_age,
		TIMESTAMPDIFF(YEAR, CONCAT(birthyear,"-", birthmonth,"-", birthday), finalgame) AS retire_age,
		TIMESTAMPDIFF(YEAR, debut, finalgame) AS career_lengh
FROM players
ORDER BY career_lengh DESC

-- 3. What team did each player play on for their starting and ending years?
SELECT 	p.nameGiven,
		s.yearID AS starting_year, 
		s.teamID AS starting_team,
        e.yearID AS ending_year, 
        e.teamID AS ending_team
FROM	players p INNER JOIN salaries s
							ON p.playerID = s.playerID
							AND YEAR(p.debut) = s.yearID
				  INNER JOIN salaries e
							ON p.playerID = e.playerID
							AND YEAR(p.finalGame) = e.yearID;
	
	-- 4. How many players started and ended on the same team and also played for over a decade?
WITH nt	AS (SELECT 	p.nameGiven,
					s.yearID AS starting_year, 
					s.teamID AS starting_team,
			        e.yearID AS ending_year, 
			        e.teamID AS ending_team
		FROM	players p INNER JOIN salaries s
								ON p.playerID = s.playerID
								AND YEAR(p.debut) = s.yearID
				  			INNER JOIN salaries e
								ON p.playerID = e.playerID
								AND YEAR(p.finalGame) = e.yearID)
SELECT *, ending_year - starting_year AS career_years
FROM nt
WHERE ending_year - starting_year > 10 AND starting_team = ending_team
