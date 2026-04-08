CREATE TABLE [dbo].[FactTeamSeasonSummary] (
    [SeasonID]                 BIGINT         NOT NULL,
    [TeamID]                   BIGINT         NOT NULL,
    [MatchesPlayed]            TINYINT        CONSTRAINT [DF_FactTeamSeasonSummary_MatchesPlayed] DEFAULT ((0)) NULL,
    [MatchesWon]               TINYINT        CONSTRAINT [DF_FactTeamSeasonSummary_MatchesWon] DEFAULT ((0)) NULL,
    [MatchesLost]              TINYINT        CONSTRAINT [DF_FactTeamSeasonSummary_MatchesLost] DEFAULT ((0)) NULL,
    [WinningPercentage]        DECIMAL (5, 2) NULL,
    [TotalRuns]                INT            DEFAULT ((0)) NULL,
    [TotalWickets]             TINYINT        CONSTRAINT [DF_FactTeamSeasonSummary_TotalWickets] DEFAULT ((0)) NULL,
    [TotalBoundaries]          INT            DEFAULT ((0)) NULL,
    [TotalPlayersParticipated] TINYINT        CONSTRAINT [DF_FactTeamSeasonSummary_TotalPlayersParticipated] DEFAULT ((0)) NULL,
    PRIMARY KEY CLUSTERED ([SeasonID] ASC, [TeamID] ASC),
    FOREIGN KEY ([SeasonID]) REFERENCES [dbo].[DimSeason] ([SeasonID]),
    FOREIGN KEY ([TeamID]) REFERENCES [dbo].[DimTeam] ([TeamID])
);

