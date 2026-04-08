CREATE VIEW vw_DimSeason
AS
SELECT 
    SeasonID AS [Season ID],
    SeasonYear AS [Season Year]
FROM dbo.DimSeason;