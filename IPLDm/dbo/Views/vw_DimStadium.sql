CREATE VIEW vw_DimStadium
AS
SELECT 
    StadiumID AS [Stadium ID],
    StadiumName AS [Stadium Name],
    City AS [City]
FROM dbo.DimStadium;