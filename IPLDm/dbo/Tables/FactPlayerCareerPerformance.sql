CREATE TABLE [dbo].[FactPlayerCareerPerformance] (
    [PlayerID]           BIGINT         NOT NULL,
    [SeasonID]           BIGINT         NOT NULL,
    [AgainstTeamID]      BIGINT         NOT NULL,
    [NoOfTeamsPlayedFor] TINYINT        NOT NULL,
    [NoOfMatchesPlayed]  INT            NOT NULL,
    [NoOfSeasonsPlayed]  TINYINT        NOT NULL,
    [NoOfManOfMatch]     INT            NULL,
    [TotalRuns]          INT            NULL,
    [TotalBallsFaced]    INT            NULL,
    [StrikeRate]         DECIMAL (5, 2) NULL,
    [BattingAverage]     DECIMAL (5, 2) NULL,
    [TotalWickets]       INT            NULL,
    [BowlingAverage]     DECIMAL (5, 2) NULL,
    [TeamID]             BIGINT         NULL,
    PRIMARY KEY CLUSTERED ([PlayerID] ASC, [SeasonID] ASC, [AgainstTeamID] ASC)
);

