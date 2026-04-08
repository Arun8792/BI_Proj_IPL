CREATE TABLE [dbo].[DimStadium] (
    [StadiumID]   BIGINT        NOT NULL,
    [StadiumName] VARCHAR (150) NOT NULL,
    [City]        VARCHAR (100) NOT NULL,
    PRIMARY KEY CLUSTERED ([StadiumID] ASC)
);

