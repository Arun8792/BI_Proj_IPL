CREATE PROC [dbo].[usp_PopulateDimStadium]
AS
BEGIN
   

    INSERT INTO dbo.DimStadium (StadiumID, StadiumName, City)
    SELECT 
        dbo.ufn_CreateKeyForString(m.venue) AS StadiumID,
        m.venue AS StadiumName,
        m.city
    FROM BI_IPL_Intern_Proj_DMStaging.dbo.Matches m
    GROUP BY m.venue, m.city
    HAVING NOT EXISTS (
        SELECT 1
        FROM dbo.DimStadium ds
        WHERE ds.StadiumName = m.venue
          
    );
END;