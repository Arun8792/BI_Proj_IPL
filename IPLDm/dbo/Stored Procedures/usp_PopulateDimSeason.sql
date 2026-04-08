CREATE PROCEDURE [usp_PopulateDimSeason]
AS
BEGIN

    INSERT INTO dbo.DimSeason (SeasonID, SeasonYear)
    SELECT 
        dbo.ufn_CreateKeyForIntegers(m.season) AS SeasonID,
        m.season AS SeasonYear
    FROM BI_IPL_Intern_Proj_DMStaging.dbo.Matches m
    GROUP BY m.season
    HAVING NOT EXISTS (
        SELECT 1
        FROM dbo.DimSeason ds
        WHERE ds.SeasonYear = m.season
    )
END;