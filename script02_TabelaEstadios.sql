BEGIN TRANSACTION;
CREATE TABLE [TB_ESTADIO] (
    [Id] int NOT NULL IDENTITY,
    [Nome] varchar(200) NULL,
    [Cidade] varchar(200) NULL,
    [Capacidade] int NOT NULL,
    CONSTRAINT [PK_TB_ESTADIO] PRIMARY KEY ([Id])
);

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Capacidade', N'Cidade', N'Nome') AND [object_id] = OBJECT_ID(N'[TB_ESTADIO]'))
    SET IDENTITY_INSERT [TB_ESTADIO] ON;
INSERT INTO [TB_ESTADIO] ([Id], [Capacidade], [Cidade], [Nome])
VALUES (1, 78838, 'Rio de Janeiro', 'Maracanã'),
(2, 99354, 'Barcelona', 'Camp Nou'),
(3, 90000, 'Londres', 'Wembley Stadium'),
(4, 75000, 'Munique', 'Allianz Arena'),
(5, 87523, 'Cidade do México', 'Estádio Azteca'),
(6, 74310, 'Manchester', 'Old Trafford'),
(7, 75817, 'Milão', 'San Siro');
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Capacidade', N'Cidade', N'Nome') AND [object_id] = OBJECT_ID(N'[TB_ESTADIO]'))
    SET IDENTITY_INSERT [TB_ESTADIO] OFF;

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20260406112627_MigracaoEstadios', N'10.0.5');

COMMIT;
GO

