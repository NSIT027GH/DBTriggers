USE [EMS]
GO

/****** Object:  Trigger [dbo].[trg_AfterInsertUser]    Script Date: 05-08-2025 14:22:39 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TRIGGER [dbo].[trg_AfterInsertUser]
ON [EMS].[dbo].[User]
AFTER INSERT
AS
BEGIN
    INSERT INTO dbo.UserInsertAuditLog (UserId, Firstname, ActionType, TimeStamp)
    SELECT  UserID,Firstname, 'INSERT', GETDATE()
    FROM INSERTED;
END;
GO

ALTER TABLE [dbo].[User] ENABLE TRIGGER [trg_AfterInsertUser]
GO

