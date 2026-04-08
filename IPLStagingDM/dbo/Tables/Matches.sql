CREATE TABLE [dbo].[Matches] (
    [id]            INT           NOT NULL,
    [season]        INT           NOT NULL,
    [city]          VARCHAR (50)  NOT NULL,
    [matchDate]     DATE          NOT NULL,
    [team1]         VARCHAR (100) NOT NULL,
    [team2]         VARCHAR (100) NOT NULL,
    [tossWinner]    VARCHAR (100) NULL,
    [tossDecision]  VARCHAR (50)  NULL,
    [result]        VARCHAR (50)  NULL,
    [dlApplied]     BIT           NULL,
    [winner]        VARCHAR (100) NULL,
    [winByRuns]     INT           NULL,
    [winByWickets]  TINYINT       NULL,
    [playerOfMatch] VARCHAR (100) NULL,
    [venue]         VARCHAR (150) NOT NULL,
    [umpire1]       VARCHAR (100) NULL,
    [umpire2]       VARCHAR (100) NULL,
    [umpire3]       VARCHAR (100) NULL,
    PRIMARY KEY CLUSTERED ([id] ASC)
);

