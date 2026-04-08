CREATE PROCEDURE [dbo].[usp_PopulateFactPlayerCareerPerformance]
AS
BEGIN
   
   Truncate table FactPlayerCareerPerformance;

    -- Insert aggregated performance data
    INSERT INTO FactPlayerCareerPerformance (
        PlayerID,
        SeasonID,
        AgainstTeamID,
        NoOfTeamsPlayedFor,
        NoOfMatchesPlayed,
        NoOfSeasonsPlayed,
        NoOfManOfMatch,
        TotalRuns,
        TotalBallsFaced,
        StrikeRate,
        BattingAverage,
        TotalWickets,
        BowlingAverage,TeamID
    )
     SELECT 
        p.PlayerID,
        s.SeasonID,
        t.TeamID AS AgainstTeamID,

        -- Teams played for
        COUNT(DISTINCT CASE 
                           WHEN d.batsman = p.PlayerName THEN d.battingteam
                           WHEN d.bowler = p.PlayerName THEN d.bowlingteam
                       END) AS NoOfTeamsPlayedFor,

        -- Matches played
        COUNT(DISTINCT d.MatchID) AS NoOfMatchesPlayed,

        -- Seasons played
        COUNT(DISTINCT m.Season) AS NoOfSeasonsPlayed,

         --Man of the Match awards
      
    COUNT(DISTINCT CASE 
                  WHEN m.PlayerOfMatch = p.PlayerName 
                  THEN m.ID 
               END) AS NoOfManOfMatch,
 

	 

        -- Batting stats
        ISNULL(SUM(CASE WHEN d.batsman = p.PlayerName THEN d.batsmanruns END),0) AS TotalRuns,
        ISNULL(COUNT(CASE WHEN d.batsman = p.PlayerName THEN 1 END),0) AS TotalBallsFaced,

        -- Strike Rate
        CAST(
            ISNULL(SUM(CASE WHEN d.batsman = p.PlayerName THEN d.batsmanruns END),0) * 100.0 /
            NULLIF(ISNULL(COUNT(CASE WHEN d.batsman = p.PlayerName THEN 1 END),0),0)
        AS DECIMAL(5,2)) AS StrikeRate,

        -- Batting Average
        CAST(
            ISNULL(SUM(CASE WHEN d.batsman = p.PlayerName THEN d.batsmanruns END),0) * 1.0 /
            NULLIF(SUM(CASE WHEN d.playerdismissed = p.PlayerName THEN 1 ELSE 0 END),0)
        AS DECIMAL(5,2)) AS BattingAverage,

        -- Bowling: wickets
        ISNULL(SUM(CASE WHEN d.bowler = p.PlayerName AND d.playerdismissed <> '' THEN 1 ELSE 0 END),0) AS TotalWickets,

        -- Bowling Average
        CAST(
            ISNULL(SUM(CASE WHEN d.bowler = p.PlayerName THEN d.totalruns ELSE 0 END),0) * 1.0 /
            NULLIF(SUM(CASE WHEN d.bowler = p.PlayerName AND d.playerdismissed <> '' THEN 1 ELSE 0 END),0)
        AS DECIMAL(5,2)) AS BowlingAverage,


		 MAX(CASE 
                WHEN d.batsman = p.PlayerName THEN t1.TeamID
                WHEN d.bowler  = p.PlayerName THEN t2.TeamID
            END) AS TeamID

    FROM DimPlayer p
    INNER JOIN BI_IPL_Intern_Proj_DMStaging.dbo.Deliveries d
           ON p.PlayerName = d.batsman OR p.PlayerName = d.bowler
    INNER JOIN BI_IPL_Intern_Proj_DMStaging.dbo.Matches m
           ON d.MatchID = m.ID
    LEFT JOIN DimSeason s
           ON m.Season = s.SeasonYear       -- Map season
    LEFT JOIN DimTeam t
           ON d.BowlingTeam = t.TeamName    -- Opponent team

    LEFT JOIN DimTeam t1
           ON d.BattingTeam = t1.TeamName   -- Player’s team when batting
    LEFT JOIN DimTeam t2
           ON d.BowlingTeam = t2.TeamName   -- Player’s team when bowling

    GROUP BY p.PlayerID, s.SeasonID, t.TeamID, p.PlayerName
END;