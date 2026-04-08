CREATE VIEW vw_DimTeam
AS
SELECT 
    TeamID AS [Team ID],
    TeamName AS [Team Name]
FROM dbo.DimTeam;