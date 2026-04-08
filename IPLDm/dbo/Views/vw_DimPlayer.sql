  CREATE VIEW vw_DimPlayer
AS
SELECT 
    PlayerID AS [Player ID],
    PlayerName AS [Player Name]
FROM dbo.DimPlayer;