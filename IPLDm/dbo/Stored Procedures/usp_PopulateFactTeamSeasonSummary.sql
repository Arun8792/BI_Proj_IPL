CREATE PROCEDURE [dbo].[usp_PopulateFactTeamSeasonSummary]
AS
BEGIN

    TRUNCATE TABLE FactTeamSeasonSummary;

    -- 1. Insert Matches Played, Won, Lost
    INSERT INTO FactTeamSeasonSummary (SeasonID, TeamID, MatchesPlayed, MatchesWon, MatchesLost)
    SELECT 
        s.SeasonID,
        t.TeamID,
        COUNT(*) AS MatchesPlayed,
        SUM(CASE WHEN m.winner = t.TeamName THEN 1 ELSE 0 END) AS MatchesWon,
        COUNT(*) - SUM(CASE WHEN m.winner = t.TeamName THEN 1 ELSE 0 END) AS MatchesLost
    FROM BI_IPL_Intern_Proj_DMStaging.dbo.matches m
         JOIN DimSeason s ON s.SeasonYear = m.season
         JOIN DimTeam t ON (t.TeamName = m.team1 OR t.TeamName = m.team2)
    GROUP BY s.SeasonID, t.TeamID;

    -- 2. Update Winning Percentage
    UPDATE f
    SET WinningPercentage = 
        CASE WHEN MatchesPlayed > 0 
             THEN CAST(MatchesWon * 100.0 / MatchesPlayed AS DECIMAL(5,2)) 
             ELSE 0 END
    FROM FactTeamSeasonSummary f;

    -- 3. Update Total Runs
    UPDATE f
    SET TotalRuns = sub.TotalRuns
    FROM FactTeamSeasonSummary f
    JOIN (
        SELECT 
            s.SeasonID,
            t.TeamID,
            SUM(d.totalruns) AS TotalRuns
        FROM BI_IPL_Intern_Proj_DMStaging.dbo.deliveries d
        JOIN BI_IPL_Intern_Proj_DMStaging.dbo.matches m ON d.matchid = m.id
        JOIN DimSeason s ON s.SeasonYear = m.season
        JOIN DimTeam t ON t.TeamName = d.battingteam
        GROUP BY s.SeasonID, t.TeamID
    ) sub
    ON f.SeasonID = sub.SeasonID AND f.TeamID = sub.TeamID;

    -- 4. Update Total Wickets
    UPDATE f
    SET TotalWickets = sub.TotalWickets
    FROM FactTeamSeasonSummary f
    JOIN (
        SELECT 
            s.SeasonID,
            t.TeamID,
            COUNT(*) AS TotalWickets
        FROM BI_IPL_Intern_Proj_DMStaging.dbo.deliveries d
        JOIN BI_IPL_Intern_Proj_DMStaging.dbo.matches m ON d.matchid = m.id
        JOIN DimSeason s ON s.SeasonYear = m.season
        JOIN DimTeam t ON t.TeamName = d.bowlingteam
        WHERE d.playerdismissed != ''
        GROUP BY s.SeasonID, t.TeamID
    ) sub
    ON f.SeasonID = sub.SeasonID AND f.TeamID = sub.TeamID;

    -- 5. Update Total Boundaries (4s + 6s)
    UPDATE f
    SET TotalBoundaries = sub.TotalBoundaries
    FROM FactTeamSeasonSummary f
    JOIN (
        SELECT 
            s.SeasonID,
            t.TeamID,
            COUNT(*) AS TotalBoundaries
        FROM BI_IPL_Intern_Proj_DMStaging.dbo.deliveries d
        JOIN BI_IPL_Intern_Proj_DMStaging.dbo.matches m ON d.matchid = m.id
        JOIN DimSeason s ON s.SeasonYear = m.season
        JOIN DimTeam t ON t.TeamName = d.battingteam
        WHERE d.batsmanruns IN (4, 6)
        GROUP BY s.SeasonID, t.TeamID
    ) sub
    ON f.SeasonID = sub.SeasonID AND f.TeamID = sub.TeamID;

    -- 6. Update Total Players Participated
    --UPDATE f
    --SET TotalPlayersParticipated = sub.TotalPlayers
    --FROM FactTeamSeasonSummary f
    --JOIN (
    --    SELECT 
    --        SeasonID,
    --        TeamID,
    --        COUNT(DISTINCT PlayerID) AS TotalPlayers
    --    FROM FactPlayerParticipation
    --    GROUP BY SeasonID, TeamID 
    --) sub
    --ON f.SeasonID = sub.SeasonID AND f.TeamID = sub.TeamID;


	-- 6. Update Total Players Participated (without using FactPlayerParticipation)
 -- 6. Update Total Players Participated (for particular Team in particular Season)
UPDATE f
SET TotalPlayersParticipated = sub.TotalPlayers
FROM FactTeamSeasonSummary f
JOIN (
    -- Batting side players (batsman + nonstriker)
    SELECT 
        s.SeasonID,
        t.TeamID,
        COUNT(DISTINCT p.PlayerName) AS TotalPlayers
    FROM BI_IPL_Intern_Proj_DMStaging.dbo.deliveries d
    JOIN BI_IPL_Intern_Proj_DMStaging.dbo.matches m 
         ON d.matchid = m.id
    JOIN DimSeason s 
         ON s.SeasonYear = m.season
    JOIN DimTeam t 
         ON t.TeamName = d.battingteam
    CROSS APPLY (VALUES (d.batsman), (d.nonstriker)) AS p(PlayerName)
    GROUP BY s.SeasonID, t.TeamID

    UNION ALL

    -- Bowling side players (bowlers)
    SELECT 
        s.SeasonID,
        t.TeamID,
        COUNT(DISTINCT d.bowler) AS TotalPlayers
    FROM BI_IPL_Intern_Proj_DMStaging.dbo.deliveries d
    JOIN BI_IPL_Intern_Proj_DMStaging.dbo.matches m 
         ON d.matchid = m.id
    JOIN DimSeason s 
         ON s.SeasonYear = m.season
    JOIN DimTeam t 
         ON t.TeamName = d.bowlingteam
    GROUP BY s.SeasonID, t.TeamID
) sub
ON f.SeasonID = sub.SeasonID AND f.TeamID = sub.TeamID;

END;