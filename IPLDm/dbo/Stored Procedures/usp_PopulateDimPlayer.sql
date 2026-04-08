CREATE PROCEDURE [dbo].[usp_PopulateDimPlayer]
AS
BEGIN
     
    INSERT INTO dbo.DimPlayer (PlayerID, PlayerName)
     SELECT DISTINCT dbo.ufn_CreateKeyForString(PlayerName) AS PlayerID,
       PlayerName
FROM (
    SELECT batsman AS PlayerName FROM  BI_IPL_Intern_Proj_DMStaging.dbo.Deliveries
    UNION
    SELECT bowler FROM BI_IPL_Intern_Proj_DMStaging.dbo.Deliveries
    UNION
    SELECT nonstriker FROM  BI_IPL_Intern_Proj_DMStaging.dbo.Deliveries
) AS PlayerList
    --GROUP BY PlayerList.PlayerName
     WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.DimPlayer dp
        WHERE dp.PlayerName = PlayerList.PlayerName
    );
END;