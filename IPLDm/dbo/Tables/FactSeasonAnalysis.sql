CREATE TABLE [dbo].[FactSeasonAnalysis] (
    [SeasonID]   BIGINT  NOT NULL,
    [MatchID]    INT     NOT NULL,
    [Team1ID]    BIGINT  NOT NULL,
    [Team2ID]    BIGINT  NOT NULL,
    [WinnerID]   BIGINT  NULL,
    [TotalRuns]  INT     NULL,
    [TotalBalls] INT     NULL,
    [Sixes]      TINYINT NULL,
    [Fours]      TINYINT NULL,
    [Wickets]    TINYINT NULL,
    [StadiumID]  BIGINT  NOT NULL,
    CONSTRAINT [PK_FactSeasonAnalysis_MatchID] PRIMARY KEY CLUSTERED ([MatchID] ASC),
    FOREIGN KEY ([SeasonID]) REFERENCES [dbo].[DimSeason] ([SeasonID]),
    FOREIGN KEY ([Team1ID]) REFERENCES [dbo].[DimTeam] ([TeamID]),
    FOREIGN KEY ([Team2ID]) REFERENCES [dbo].[DimTeam] ([TeamID]),
    FOREIGN KEY ([WinnerID]) REFERENCES [dbo].[DimTeam] ([TeamID]),
    CONSTRAINT [FK_FactSeasonAnalysis_StadiumID] FOREIGN KEY ([StadiumID]) REFERENCES [dbo].[DimStadium] ([StadiumID])
);

