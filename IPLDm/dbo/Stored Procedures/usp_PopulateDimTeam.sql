CREATE PROCEDURE [usp_PopulateDimTeam]
AS
BEGIN
     

    INSERT INTO dbo.DimTeam (TeamID, TeamName)
    SELECT 
        dbo.ufn_CreateKeyForString(t.TeamName) AS TeamID,
        t.TeamName
    FROM (
        SELECT DISTINCT Team1 AS TeamName FROM BI_IPL_Intern_Proj_DMStaging.dbo.Matches
        UNION
        SELECT DISTINCT Team2 AS TeamName FROM BI_IPL_Intern_Proj_DMStaging.dbo.Matches
    ) t    -- in case new team is present in either of the Teams
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.DimTeam dt
        WHERE dt.TeamName = t.TeamName
    );
END;