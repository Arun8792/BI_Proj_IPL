 CREATE PROC [dbo].[usp_PopulateFactSeasonAnalysis] 
as 
Begin

-- clear the data
truncate table FactSeasonAnalysis;

--Insert the data
INSERT INTO dbo.FactSeasonAnalysis(SeasonID, MatchID, Team1ID, Team2ID, WinnerID, TotalRuns, TotalBalls, Sixes, Fours, Wickets,StadiumID
)
select DS.SeasonID as SeasonID, 
       M.id as MatchID, 
	   DT1.TeamID as team1, 
	   DT2.TeamID as team2,  
	   DT3.TeamID as winner, 

	sum(DL.totalruns) as TotalRuns, count(DL.ball) as totalballs,
    SUM(CASE WHEN DL.playerDismissed != '' THEN 1 ELSE 0 END) AS wickets,
    SUM(CASE WHEN DL.batsmanruns = 4 THEN 1 ELSE 0 END) AS Fours,
    SUM(CASE WHEN DL.batsmanruns = 6 THEN 1 ELSE 0 END) AS Sixes,

	--new
	DSd.StadiumID
from BI_IPL_Intern_Proj_DMStaging.dbo.Matches  M
inner join DimSeason DS on m.season = DS.SeasonYear
inner Join DimTeam DT1 on m.team1 = DT1.TeamName
inner Join DimTeam DT2 on m.team2 = DT2.TeamName
inner Join DimTeam DT3 on m.winner = DT3.TeamName
inner Join BI_IPL_Intern_Proj_DMStaging.dbo.deliveries DL on DL.matchId = M.id 
	--new
INNER JOIN DimStadium DSd ON DSd.StadiumName = M.venue 
GROUP BY 
    DS.SeasonID,
    M.id,
    DT1.TeamID,
    DT2.TeamID,
    DT3.TeamID,
		--new
	DSd.StadiumID
ORDER BY 
    MatchID;
end