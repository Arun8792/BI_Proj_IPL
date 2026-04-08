CREATE TABLE [dbo].[Deliveries] (
    [matchId]         INT           NOT NULL,
    [inning]          TINYINT       NULL,
    [battingTeam]     VARCHAR (100) NOT NULL,
    [bowlingTeam]     VARCHAR (100) NOT NULL,
    [overs]           TINYINT       NOT NULL,
    [ball]            TINYINT       NOT NULL,
    [batsman]         VARCHAR (100) NOT NULL,
    [nonStriker]      VARCHAR (100) NOT NULL,
    [bowler]          VARCHAR (100) NOT NULL,
    [isSuperOver]     BIT           NULL,
    [wideRuns]        TINYINT       NULL,
    [byeRuns]         TINYINT       NULL,
    [legbyeRuns]      TINYINT       NULL,
    [noballRuns]      TINYINT       NULL,
    [penaltyRuns]     TINYINT       NULL,
    [batsmanRuns]     TINYINT       NULL,
    [extraRuns]       TINYINT       NULL,
    [totalRuns]       TINYINT       NULL,
    [playerDismissed] VARCHAR (100) NULL,
    [dismissalKind]   VARCHAR (50)  NULL,
    [fielder]         VARCHAR (100) NULL
);

